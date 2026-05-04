sealed class NewsState{}

class InitState extends NewsState{}

class GetNewsLoadingState extends NewsState{}
class GetNewsErrorState extends NewsState{}
class GetNewsSuccessState extends NewsState{}

class GetSourceLoadingState extends NewsState{}
class GetSourceErrorState extends NewsState{}
class GetSourceSuccessState extends NewsState{}

class OnChangeCategoryState extends NewsState{}