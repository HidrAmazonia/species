data {
  int<lower=0> N;
  vector<lower=0>[N] agr;
  vector<lower=0>[N] diameter;
}
transformed data {
  real dmax = max(diameter);
}
parameters {
  real<lower=0.01, upper=100> gmax;
  real<lower=0.1, upper=1> d;
  real<lower=0.001, upper=3> ks;
  real<lower=0> sigma;
}
transformed parameters {
  real dopt = d .* dmax;
}
model {
  log(agr) ~ normal(log(gmax.*exp(-0.5 *square(log(diameter./dopt)./ks))), sigma);
}

