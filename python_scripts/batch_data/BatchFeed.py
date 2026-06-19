import json


class BatchFeed:
    def __init__(self, feed_type):
        self.data = None
        self.feed_type = feed_type
        self.filespec = None
        self._read_filespec()

    def read_data(self, batch_row):
        self.data = batch_row.split("|")

    def dump_data(self):
        return "|".join(self.data) # joins with a separator of | to create the batch row string
        
    def _read_filespec(self):
        """
        Based on feed_type selects the correct filespec json file and reads it as a list of dictionaries
        The format of the filespec file is:
        {"1": "first_field_name", "2": "second_field_name",...}
        
        :return: 
        """
        filespec_file = f"filespecs/filespec_{self.feed_type}.json"
        with open(filespec_file, 'r') as f:
            self.filespec = json.load(f)
    
    def edit_field_by_name(self, field_name, new_value):
        """
        Edits the value of a field in the batch data based on the field name.
        
        :param field_name: The name of the field to edit
        :param new_value: The new value to set for the field
        :return: 
        """
        if new_value is None:
            new_value = ""
        new_value = str(new_value)
        for key, value in self.filespec.items():
            if value == field_name:
                index = int(key) - 1  # Convert to zero-based index
                if index < len(self.data):
                    self.data[index] = new_value
                else:
                    raise IndexError(f"Index {index} is out of range for the batch data.")
                return
        
    def edit_field_by_index(self, index, new_value):
        """
        Edits the value of a field in the batch data based on the field index.
        
        :param index: The index of the field to edit (1-based)
        :param new_value: The new value to set for the field
        :return: 
        """
        zero_based_index = index - 1  # Convert to zero-based index
        if zero_based_index < len(self.data):
            self.data[zero_based_index] = new_value
        else:
            raise IndexError(f"Index {index} is out of range for the batch data.")
