function area = plot_error_rates(frr, far)
%PLOT_ERROR_RATES Plot the supplied false rejection and acceptance rates.
%   AREA is the signed integral in the supplied threshold order.
if numel(frr) ~= numel(far)
    error('TPMI:RateCount', 'The input series must contain the same number of rates.');
end
figure;
plot(frr(:), far(:), 'b-');
xlabel('False rejection rate');
ylabel('False acceptance rate');
area = trapz(frr(:),far(:));
end
