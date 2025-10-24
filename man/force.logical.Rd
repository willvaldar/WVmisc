\name{force.logical}
\alias{force.logical}
\title{Force value to be interpreted as a logical
}
\description{
Pass through method that converts NULLs, NAs and emtpy vectors into a logical value.
}
\usage{
force.logical(x, null = FALSE, na = FALSE, empty = FALSE, blank = FALSE)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
	A vector or scalar value to be interpreted as TRUE or FALSE.
}
  \item{null}{
	The logical value to be returned if x is NULL (default is FALSE)
}
  \item{na}{
	The logical value to be returned for elements of x that are NA (default is FALSE).
}
  \item{empty}{
	The logical value to be returned if x has zero length (default is FALSE).
}
  \item{blank}{
	The logical value to be returned for elements of x that are character strings of zero length. 
}
}
\details{
	Problem definition: Rs "if" statements evaluate all conditions whether or not it is necessary to do so. Eg,
\code{
     x <- NA
     ...
     if (!is.na(x) & x > 0)
}
The above condition will evaluate as (FALSE & NA) -> (NA) -> throw error, whereas in other languages the second component is not evaluated if the first is FALSE and no error would be thrown. The default solution to this is to use multiple nested if statments like
\code{
     if (!is.na(x)) \{ if (x>0) \{
}
However, that is expensive on nesting and brackets. A better alternative:
\code{
     if (!is.na(x) & force.logical(x>0))
}
 or more explicitly
\code{
     if (!is.na(x) & force.logical(x>0, na=FALSE))
}
 or, for this example, most concisely
\code{   if (force.logical(x>0))
}
Whichever, this means the condition requires only one if statement.
}
\value{
	A logical vector of length equal to that of x if length(x)>=1 or a logical scalar otherwise.
}
\references{
}
\author{
William Valdar <william.valdar@unc.edu>
}
\examples{
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
