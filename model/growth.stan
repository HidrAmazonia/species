data {
  int<lower=0> N;
  int<lower=1> S;
  vector<lower=0>[N] agr;
  vector<lower=0>[N] diameter;
  array[N] int<lower=1, upper=S> species;
}
transformed data {
  vector[S] dmax = rep_vector(0, S);
  for (n in 1:N) {
    dmax[species[n]] = fmax(dmax[species[n]], diameter[n]);
  }
}
parameters {
  vector<lower=0.01, upper=100>[S] gmax;
  vector<lower=0.1, upper=1>[S] d;
  vector<lower=0.001, upper=3>[S] ks;
  real<lower=0.01> sigma;
}
transformed parameters {
  vector[S] dopt = d .* dmax;
}
model {
  log(agr) ~ normal(log(gmax[species] .* exp(-0.5 * square(log(diameter ./ dopt[species]) ./ ks[species]))),
                    sigma);
}
