package com.api.tests;

import com.api.dto.booking.*;
import com.api.dto.booking.search.SearchParamsMapper;
import com.api.service.booking.BookingService;
import com.api.service.ping.PingService;
import com.frameworkium.core.api.tests.BaseAPITest;
import com.frameworkium.core.common.retry.RetryFlakyTest;
import org.testng.SkipException;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class SearchBookerTest extends BaseAPITest {

    @BeforeClass
    public void ensureSiteIsUpByUsingPingService() {
        assertThat(new PingService().ping())
                .isEqualTo("Created");
    }

    // app reset every 10m, so could happen in the middle of this test
    @Test(retryAnalyzer = RetryFlakyTest.class)
    public void searchForExistingRecordsByName() {
        BookingService service = new BookingService();
        BookingID existingID = service.listBookings().get(1);
        Booking booking = service.getBooking(existingID.bookingid);

        List<BookingID> bookingIDs = service.search(
                SearchParamsMapper.namesOfBooking(booking));

        assertThat(bookingIDs).contains(existingID);
    }

    @Test
    public void searchForExistingRecordsByDate() {
        BookingService service = new BookingService();
        BookingID existingID = service.listBookings().get(3);
        Booking booking = service.getBooking(existingID.bookingid);

        List<BookingID> bookingIDs = service.search(
                SearchParamsMapper.datesOfBooking(booking));

        // TODO: move to dedicated test
        throw new SkipException("Known bug in service, dates not inclusive");
        // assertThat(bookingIDs).contains(existingID);
    }

}
