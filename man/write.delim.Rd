\name{write.delim}
\alias{write.delim}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{Write a tab-delimited file.
}
\description{
	This function provides a partner function for \code{utils::read.delim()}.
}
\usage{
write.delim(..., quote = FALSE, row.names = FALSE, sep = "\t")
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{\dots}{
	Arguments passed to \code{?utils::write.table()}/.
}
  \item{quote}{
	Quote strings? See \code{?utils::write.table()}.
}
  \item{row.names}{
	Whether to write row names. See \code{utils::write.table()}.
}
  \item{sep}{
	The string separator. See \code{?utils::write.table()}.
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
function (..., quote = FALSE, row.names = FALSE, sep = "\t") 
{
    write.table(..., sep = sep, quote = quote, row.names = row.names)
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
