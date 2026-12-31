Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746236;
	b=OUgTqdFXU01c2GkNa9beTxR388ZYhwDTxxT3OSs6EURSuzr6eYK/WLJTSghOpzYQUnoI
	 bmfHzT+9efgA7p73kZMg9hj/gL5o3JICFGa+VOpfRkEe3l14ZToZ8tV4qKuzBw7EdsGqZ
	 yPar0+I/5FjenmCAeQJXSgDjNlo7zhVW4x+Y/evMyI1oW0JlM6nXmsqhiuzDVOhfTDnHL
	 mhwPNf6y2yU27DMB2pyBVzc/dGIGCVK34Oh+zkdiNcEZ+5+DF0cmSKspx3f7+R4dTVamz
	 SyUXTVH9nbfIm6ndX0WD160kJdI2hqoss24jS3pLvYz3iYobpWs8iitCDltn+u3ZTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SW0+3GNZ4nQ99cFTYVZIzCyhHOhWV0LIE+t+UkxcVJg=;
	b=G3kL/YsRVBcRLVvHZhTnJ5AsDmhPadrIoOH7BkhFyzK6011r4UfGR735c09WkT3gEbsK
	 lCrSrVAh2kelSxKbm5+km0rYD0v4hRZlY00Q9qdzyg5YaEBnQ+K75ZHvMQgPbLXHOylqr
	 sDr9tpTLOrDZ+PlrC34DNTRhEAezeZATUfEHE/vz4u/G9SOjs42z8xFuEbXtP6gBYxH9m
	 sS12DEA0TqEt7OWKTcYbfwxwvalYJjEVkkRfF0PMZKcnv9mkskzvKU7tsVtSNI8j8Eq1j
	 8J2uJGt0f1npnjieRT2kBx7aRZbn2IHOPxWHnPWWzeM72EgFBn/3avCJa9bGBMBxSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCPfvTV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD233606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 19:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCPfvTV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF221F000C4;
	Thu, 31 Dec 2026 19:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746236;
	bh=SW0+3GNZ4nQ99cFTYVZIzCyhHOhWV0LIE+t+UkxcVJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCPfvTV8Rh4Vucy7zeMDvcmHf8WuHXR5bDoKvPUBoZyTxHqBseUD5yH4RJ8XlVdDk
	 IN7jEZPkJJrA5hcA5jqH+0zijRHyaA+Gqs189Uez/9NgR7aX5YGE2x155gZ3LObNYi
	 TMFxXcRrv0L2BBOR27Hx51FZlMePaMpxvzCVGy+81GtX6WZ5gMST7yo979KLMNTqe8
	 slGnIahWV15O6JXKL3grf2t9f8Tld+bkH45/nNlwdzro2+VO0V5Nc1PQpvK+CqYOGJ
	 OMweQsWvRQUJPUaLlh0fzDJgjUDLe8ZrpS4Z0VWPpr18PoDTkLhWYL8+szsgswLDFW
	 YC7JpkmSamj1w==
Message-ID: <sashiko-outbox-294184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] crypto: Require a priority attribute for UPDATEALG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamad Raizudeen" <raizudeen.kerneldev@gmail.com>, herbert@gondor.apana.org.au
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org
In-Reply-To: <20261231193424.39466-4-raizudeen.kerneldev@gmail.com>
References: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
 <20261231193424.39466-4-raizudeen.kerneldev@gmail.com>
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
Date: Thu, 31 Dec 2026 19:43:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: missing Fixes trailer for commit a38f7907b926
--

commit ed93e51a4686aa0f8bb4ddc417cbb7908699f19e
Author: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

> crypto: Require a priority attribute for UPDATEALG
>
> The only thing CRYPTO_MSG_UPDATEALG can change is the priority. But the
> handler also accepts a message without a priority attribute, in that
> case it still tears down every instance spawned from the target
> algorithm while changing nothing at all, silently discarding custom
> priorities set on those instances.
>
> Reject UPDATEALG messages that do not include a priority attribute to
> avoid removing spawned instances when there is no priority update to
> apply.
>
> Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

[Severity: Low]
This fixes a bug in crypto_update_alg() that has been present since the
userspace configuration API was introduced.  Should this include:

  Fixes: a38f7907b926 ("crypto: Add userspace configuration API")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231193424.3946=
6-1-raizudeen.kerneldev@gmail.com?part=3D3
