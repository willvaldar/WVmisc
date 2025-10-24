\name{mdlist.put}
\alias{mdlist.put}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{mdlist.put
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
mdlist.put(obj, key, value)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{obj}{
%%     ~~Describe \code{obj} here~~
}
  \item{key}{
%%     ~~Describe \code{key} here~~
}
  \item{value}{
%%     ~~Describe \code{value} here~~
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
%%  ~~who you are~~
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
function (obj, key, value) 
{
    num.keys <- length(key)
    if (0 == num.keys) {
        stop("Argument 'key' must have at least one element\n")
    }
    if (1 == num.keys) {
        obj[[key]] <- value
        return(obj)
    }
    if (1 < num.keys) {
        if (!mdlist.has(obj, key[1])) {
            obj[[key[1]]] <- list()
        }
        obj[[key[1]]] <- mdlist.put(obj[[key[1]]], key[-1], value)
    }
    obj
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
