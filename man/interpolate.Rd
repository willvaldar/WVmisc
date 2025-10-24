\name{interpolate}
\alias{interpolate}
\title{Linear interpolation of numbers
}
\description{Wrapper for \code{approx()} that linearly projects missing data at the front and back. project determines how many terminal non-missing points are used to calculate a a projection slope.
}
\usage{
interpolate(x, y, xout, project = 1, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{y}{
%%     ~~Describe \code{y} here~~
}
  \item{xout}{
%%     ~~Describe \code{xout} here~~
}
  \item{project}{
%%     ~~Describe \code{project} here~~
}
  \item{\dots}{
%%     ~~Describe \code{\dots} here~~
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
function (x, y, xout, project = 1, ...) 
{
    yout <- approx(x, y, xout = xout, ...)$y
    na <- is.na(yout)
    if (0 < project & any(na)) {
        known <- which(!na)
        if (na[1]) {
            k <- known[1]
            front <- 1:(k - 1)
            loc <- yout[k]
            slope <- (yout[k + project] - loc)/project
            yout[front] <- loc + (front - k) * slope
        }
        if (tail(na, 1)) {
            k <- tail(known, 1)
            back <- length(yout):k
            loc <- yout[k]
            slope <- (loc - yout[k - project])/project
            yout[back] <- loc + (back - k) * slope
        }
    }
    list(x = xout, y = yout)
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
