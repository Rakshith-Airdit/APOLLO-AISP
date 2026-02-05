sap.ui.define(["sap/m/MessageToast"], function (MessageToast) {
  "use strict";

  return {
    _formatStringToDate: function (sDate) {
      if (!sDate) {
        return null;
      }
      // Converts "2026-01-28" or ISO string into a JS Date object
      return new Date(sDate);
    },
  };
});
