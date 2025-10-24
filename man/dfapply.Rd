\name{dfapply}
\alias{dfapply}
\title{dfapply -- apply a function over subsets of a data frame}
\description{
  Apply a function over all subsets of a data frame, where each subset is specified by a unique combination of the levels of certain factors. This is an alternative to the functions \code{tapply} and \code{by} in package:base. 
}
\usage{
dfapply(data, INDICES, FUN,
    results = list(), results.add.FUN = c,
    matched.vector = FALSE,
    pass.key.to.FUN = is.list(INDICES),
    ...)
}
\arguments{
  \item{data}{
    A \code{data.frame} object.
}
  \item{INDICES}{
    a factor or a list of factors, each of length \code{nrow(data)}.
}
  \item{FUN}{
    a function to be applied to each data frame subset of \code{data}. This function should expect its first argument to be the data frame subset. If \code{INDICES} is a factor, then any remaining arguments in \code{...} are passed along to the function. However, if \code{INDICES} is a list or data frame then \code{FUN} should *also* expect a second argument: a data frame comprising a single row that contains only the values of \code{INDICES} specifying the subset. Often, a user-specified \code{FUN} will simply ignore this second argument.
}
  \item{results}{
    an object that will hold the results of applying \code{FUN} to each data frame subset. This object is then returned to the client when the function completes. \code{results} is typically specified in conjunction with \code{results.add.FUN} (see below). If \code{matched.vector=TRUE} then this argument (and its partner \code{results.add.FUN}) is ignored. See details.
}
  \item{results.add.FUN}{
    a function to add each result of \code{FUN} to \code{results}. This function is used to update the \code{results} object with each time \code{FUN} is applied to a new data subset. It should expect its first argument to be the \code{results} object, and its second argument to be the output of \code{FUN}. Its return value should be an updated \code{results} object. If \code{matched.vector=TRUE} then this is ignored. See details.
}
  \item{matched.vector}{
    optionally return a vector of length \code{nrow(data)} whose ith element corresponds to the ith row of \code{data} for all i. For this to work, \code{matched.vector==TRUE} assumes that \code{FUN(x)} always returns a vector of length \code{nrow(x)}.
}
  \item{\dots}{
    additional (3rd, 4th, etc) arguments passed to \code{FUN}.
}
}
\details{
  Let sdata be a subset of \code{data} that corresponds to a unique combination of levels of the factors listed in \code{INDICES}, s>0 be the number of rows of sdata, S be the number of subsets, and \code{udata <- sdata[,names(INDICES)]} (assuming \code{INDICES} is named to match colnames of \code{data}). Under default settings, this function applies an arbitrary function \code{FUN(sdata,udata,...)} to each sdata, storing the output in a S-length list \code{results}. Respecifying \code{results}, \code{results.add.FUN}, and \code{FUN} allows alternative forms of output and storage. For example, setting \code{results=NULL, results.add.FUN=rbind} and setting \code{FUN} to return a data frame leads to the final return value being a single data frame of results. Setting  \code{results=NULL, results.add.FUN=rbind, FUN=function(x){x}} leads to the final return value being a simple reordering of \code{data}. 
  
  Sometimes \code{FUN} will be set to always return a vector of length \code{nrow(sdata)}, such that the function is being used to assign a single number for each \code{data} row (eg, a score for each row that is subset-aware). In such cases, note that the indices of the returned vector would not necessarily match those of \code{data}. Rather, \code{results} would be built up subset by subset, such that the first s elements would be, for example, the elements that matched subset S=1. In such cases, there are two options: either make \code{FUN} return the entire data subset (with the scores) and use \code{results} and \code{results.add.FUN} to create a single (albeit reordered) data frame as the return value, OR have \code{FUN(sdata,...)} return the vector of length s but set \code{matched.vector=TRUE}. In this latter case, \code{results} is assumed to fill up to length \code{nrow(data)} and each result from \code{FUN} is assigned to \code{results} with reference to where the input row was in \code{data}.
}
\value{
  An object containing the results of applying \code{FUN} over subsets of \code{data}. If \code{matched.vector=FALSE}, then the object will be of the same type as \code{results}, and the order of the elements (or rows) will not necessarily correspond to the row order in \code{data}. If \code{matched.vector=TRUE}, the return value will be a vector of length \code{nrow(data)} whose elements correspond exactly to those in \code{data}.
}
\references{
}
\author{
William Valdar
}
\note{
}
\seealso{
}
\examples{
d <- data.frame(
    batch=rep(1:3,length.out=100),
    day=rep(1:2, length.out=100),
    weight=rnorm(100)^2)

dfapply(d, d$batch, nrow)

d$DayBatchMeanWeight <- dfapply(d, d[,c("batch","day")],
    function(x,...){mean(x$weight)},
    matched.vector=TRUE)

DayMeans <- dfapply(d, list(day=d$day),
    function(x,u){u$weight <- mean(x$weight); u },
    results = NULL, results.add.FUN = rbind )
}
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
