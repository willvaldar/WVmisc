\name{object.sizes}
\alias{object.sizes}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{User-friendly listing of memory consumption by all objects
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
object.sizes(env = parent.frame(), sort = "sd", format = "Mb")
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{env}{
%%     ~~Describe \code{env} here~~
}
  \item{sort}{
%%     ~~Describe \code{sort} here~~
}
  \item{format}{
%%     ~~Describe \code{format} here~~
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
function (env = parent.frame(), sort = "sd", format = "Mb") 
{
    obs <- objects(name = env)
    sizes <- numeric(length(obs))
    for (i in 1:length(obs)) {
        sizes[i] <- eval(parse(text = paste("object.size(", obs[i], 
            ")")), env = env)
    }
    names(sizes) <- obs
    if ("sd" == sort) {
        sizes <- sizes[order(-sizes)]
    }
    if ("Mb" == format) {
        sizes <- round(sizes/2^20, 3)
    }
    sizes
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
