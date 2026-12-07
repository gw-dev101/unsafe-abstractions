fun f ->
  let exception E in
  f (fun x ->
    (match None with None -> x | Some g -> f g);
    raise E)