// Legacy front-end drift: assumes unstable endpoints and old fields.
(function () {
  function fetchTotals() {
    fetch('/api/charge.php?merchant_id=1&customer_id=1&amount=1.111')
      .then(function (r) { return r.json(); })
      .then(function (x) {
        var el = document.getElementById('legacy-total');
        if (el) {
          el.innerText = 'Latest amount: ' + x.amount + ' (raw=' + x.raw_amount + ')';
        }
      })
      .catch(function () {});
  }

  setInterval(fetchTotals, 5000);
  fetchTotals();
})();
