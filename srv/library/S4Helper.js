function formatISODateForS4(dateInput = null, timeZone = "Asia/Kolkata") {
  if (!dateInput) {
    const d = new Date();
    const ymd = d.toLocaleDateString("en-CA", {
      timeZone,
      year: "numeric",
      month: "2-digit",
      day: "2-digit",
    });
    return `${ymd}T00:00:00`;
  }

  // If date is already in YYYY-MM-DD format, use it directly
  if (typeof dateInput === "string" && /^\d{4}-\d{2}-\d{2}$/.test(dateInput)) {
    return `${dateInput}T00:00:00`;
  }

  // Try to parse as local date first (ignore timezone)
  const d = new Date(dateInput);
  if (isNaN(d.getTime())) {
    throw new Error("Invalid date input");
  }

  // Get date components in local time, not timezone adjusted
  const year = d.getFullYear();
  const month = String(d.getMonth() + 1).padStart(2, "0");
  const day = String(d.getDate()).padStart(2, "0");

  return `${year}-${month}-${day}T00:00:00`;
}

function formatSAPDateString(dateInput = null, timeZone = "Asia/Kolkata") {
  if (!dateInput) {
    const d = new Date();
    d.setHours(0, 0, 0, 0); // Ensure time is set to midnight
    const timestamp = d.getTime(); // Get timestamp in milliseconds
    return `/Date(${timestamp})/`; // Wrap in /Date() format
  }

  // If date is already in YYYY-MM-DD format, use it directly
  if (typeof dateInput === "string" && /^\d{4}-\d{2}-\d{2}$/.test(dateInput)) {
    const d = new Date(dateInput);
    d.setHours(0, 0, 0, 0); // Ensure time is set to midnight
    const timestamp = d.getTime(); // Get timestamp in milliseconds
    return `/Date(${timestamp})/`; // Wrap in /Date() format
  }

  // Try to parse as local date first (ignore timezone)
  const d = new Date(dateInput);
  if (isNaN(d.getTime())) {
    throw new Error("Invalid date input");
  }

  // Get timestamp in milliseconds
  d.setHours(0, 0, 0, 0); // Ensure time is set to midnight
  const timestamp = d.getTime();

  return `/Date(${timestamp})/`; // Wrap in /Date() format
}

module.exports = { formatISODateForS4, formatSAPDateString };
