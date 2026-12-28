Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457019;
	b=VSY5tLc2kBBruopdv9AaC7xTZE7ejt2omw2Lt5MqCDL9mjSO33XpnLkgbG4ClL0aL1a0
	 Nb/NapKVVcptUwrZ62ovoMxzLftjV6FpBSZ9WhonmnzJL6/OoHUbNEHU5Jm+2bjo4oVY4
	 66+beRwDaWgNPz09VYUxCVuo7Oz0F3JOX4TFTPukNlOWYK38++DNjJMzQFgXTjeOs2Y4e
	 aL08ymffG7Oj+wx5qrxf/46tLxhE3cSFdJHkFsHI0ipg3JgFILIQuBEldqK8d3f5VoOfr
	 FJLhZ2XQ58aBjpNZOqSQ9l+3Wshg2kKjSxQIGJED9g5s4ev7idDc6ykCK71QNC7xC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g9jbubqgCtjJlXMGOqSqoZTE/dW61fv4KjFJVukgl/s=;
	b=BhFnXq4LfHF24dP8oluoE4yVQydXgQp8R+b/00D4Rd5Al0f2+pdrygqolVto6B8hcP6K
	 u9aNRhYKJlLKpuhRA68f/0Wu8xddakobpNAscJCDOMdRmRoy8/LiWj/SSVhJoE/4i32Yw
	 MU0fzv7Jj+DMUASep2o+4P+zy6hDlniNz41nllesZMVL0+DhAls2183Wj3acKJFDlPWUK
	 DO/vl3wR/dSGBd+N0jM6Zmo3CwDJdu7zgkq1P+wDa/Adf/cxtArDB1X/tZ6mT9ELW85u6
	 aXAK11Ag5bCKxJDqmEWxTD9nh5wXtgb4rD/+yrZucLkNMqfW7BFzfnM0p6++NsPDDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgRnzJfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FDC606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgRnzJfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE6A1F000D9;
	Mon, 28 Dec 2026 11:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457018;
	bh=g9jbubqgCtjJlXMGOqSqoZTE/dW61fv4KjFJVukgl/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OgRnzJfa+JfQqpH24SZM7VM7vKHVBJkzEH3BrJ0UohfKFXHzs+NwbxamCB4KOR+BL
	 5LN5m6796/9lf6HkExnL4HpE6Zduoe26CYHHtSNxuEWVXyPrcjlE+tNiMtqzoUzw3L
	 zS6SC/oi1LoXA6wqdqMz/bZ47sRP/pToG7aqRWVYWucTEiZez3MUY0Y1CjGJ9Cxq2l
	 wNaL6LhMECLb8qC0OXME1/MwvkA47s8ttu3IHHK/vBy65vSDgAYTAO8rjW8wglHzWo
	 Jg/9xRuVekKYsoMSTi0izSVs7iu+JZaAYfIOpMXzgYsS7TvvcWPdGak/0DLXwYYiZi
	 H6vqr25h3f6GQ==
Message-ID: <sashiko-outbox-290300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/10] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap's
 compression request to PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:23:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: acomp: commit subject concatenates two separate patch
  titles
--

commit 4f55a841f800c53d5c84ed6869f03902879414b9
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap's compression request to PAGE_SIZE

This commit adds a unit_size field and acomp_request_set_unit_size()
helper to struct acomp_req for batching, propagates it in
acomp_fbreq_on_stack_init(), and sets zswap's compression request unit
size to PAGE_SIZE.

> crypto: acomp - Define a unit_size in struct acomp_req to enable batching=
 mm: zswap: Set the unit size for zswap's compression request to PAGE_SIZE

[Severity: Low]
The subject line concatenates two separate commit titles ("crypto: acomp
- ..." and "mm: zswap: ...") into a single 144-character line, likely
from squashing two patches together.  Replacing it with a single concise
subject line would clean up the git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D6
