\name{formula.as.string}
\alias{formula.as.string}
\title{Return a string representation of a formula.
}
\description{
	Safely converts a formula object into a scalar character string that corresponds to the formula as originally written. If a list of formulae is passed, an equal-length vector of formula strings is returned. If a character vector is passed, it is returned unchanged. Note that the R function \code{as.character} applied to a formula object breaks up the formula into component pieces. 
}
\usage{
formula.as.string(x)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
	An object of type \code{formula}.
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
	A character of length equal to the number of formulae in x.
}
\author{
William Valdar <william.valdar@unc.edu>
}
\seealso{
	\code{split.formula}
}
\examples{
##---- Should be DIRECTLY executable !! ----
##-- ==>  Define data, use random,
##--	or do  help(data=index)  for the standard data sets.

## The function is currently defined as
function (x) 
{
    if (is.character(x)) {
        return(x)
    }
    if (is.formula(x)) {
        return(paste(deparse(x), collapse = ""))
    }
    if (is.list(x)) {
        strings <- NULL
        for (i in 1:length(x)) {
            strings <- c(strings, formula.as.string(x[[i]]))
        }
        return(strings)
    }
    stop("Cannot convert object of class ", class(form), " to string\n")
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
