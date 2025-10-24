\name{map.eq}
\alias{map.eq}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{Substitute all elements using a look-up table
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
map.eq(x, lookup = NULL, from = NULL, to = NULL)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{lookup}{
%%     ~~Describe \code{lookup} here~~
}
  \item{from}{
%%     ~~Describe \code{from} here~~
}
  \item{to}{
%%     ~~Describe \code{to} here~~
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
%%  \item{comp1 }{Description of 'comp1'}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
\references{
%% ~put references to the literature/web site here ~
}
\author{
William Valdar <william.valdar@unc.edu>
}
\note{
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
##---- Should be DIRECTLY executable !! ----
##-- ==>  Define data, use random,
##--	or do  help(data=index)  for the standard data sets.

## The function is currently defined as
function (x, lookup = NULL, from = NULL, to = NULL) 
{
    y <- x
    if (!is.null(from) & !is.null(to)) {
        if (length(from) != length(to)) {
            stop("Arguments $from and $to must be the same length\n")
        }
        for (k in 1:length(from)) {
            i <- x == from[k]
            y[i] <- to[k]
        }
    }
    if (!is.null(lookup)) {
        y <- map.eq(y, from = names(lookup), to = unlist(lookup))
    }
    return(y)
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
