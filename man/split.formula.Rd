\name{split.formula}
\alias{split.formula}
\title{Split a formula into its component parts.
}
\description{
	This function uses the \code{terms()} function and other related constructs to split a formula into its component parts. Given a formula object or a character string that could be coerced into a formula, \code{split.formula()} returns a list containing character vectors corresponding to the predictor variables, the predictors, the response variables and the responses.
}
\usage{
split.formula(x, simplify = FALSE)
}
\arguments{
  \item{x}{
	An object of type \code{formula} or a character scalar that could be interpreted as a formula (eg, using \code{as.formula}).
}
  \item{simplify}{
	Simplify the formula. See \code{simplify} in  \code{base::terms}.
}
}
\details{
	This function can be seen as providing more detailed information \code{as.character(as.formula(x))}.
}
\value{
A list of formula components
  \item{formula }{The original formula as a character string}
  \item{response }{The LHS of the formula}
	\item{response.vars }{The names of all variables in the LHS of the formula}
	\item{predictors }{The terms in the RHS of the formula}
	\item{predictor.vars }{The names of all variables in the RHS of the formula}
}
\author{
William Valdar <william.valdar@unc.edu>
}
\note{
%%  ~~further notes~~
}
\seealso{
}
\examples{
	sf <- split.formula(log(weight) ~ sex + age^2 + age + age:sex + (1|cohort))
}
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
