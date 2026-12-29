Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544549;
	b=hrxw+Zgax697xTPb2h+IkGshBojLUXs9hXfpSacfOr1WogqfwwUbriSrt7k0M7ct4lQ7
	 VmXnZm+TyKRxBAL/xz2a7JS9IDsypsR1KxFLQ1OSWfArna0nFIvTOXl+JRal7oRojIupc
	 Cez1iGZY+IEXBMzh2XiE8k9qFFT4oB5WM1GlUNuH7mJSFpF0j/uw1kItJuMOnRThFVVyA
	 /1rrAwDiTGwRZQtNS/PxKfr8SV2r1aFYmwdkeqlGN1JxeCixZKVIZR04ukEV6kxYszE5T
	 TlsKxQtkk+94KnboRzfwqM5HcWWHPnSELNSP4JVHRcJaMu3refnzbOFPZwOeajWKH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DRRzkpQ9zEl6/npOmyZcwWpnjpDdzbTCoM2AjYDU6tE=;
	b=NoVeqj0iKDN/wHGoSbpXU5ifnBqSIzGceTkTcVVtNeKMF0DTDGWkqMpu1m5RL3g8lrnE
	 uooLPSPBeSm6l4QoyblgTe1ri+DF+3hb7yzP/Tz4ocBD7Ipa7ycXv1GUX0Z/4nJmmMzpY
	 3mnERRZmUt5acyux8uu4hC4SZkATQ2cm48oXrOAwzWFzgbq5/FXwyp2oRp5cM47cFrt6F
	 OIZ5TfHbsf0mBm0PR2xTzaDC7n6cCcNfCUku4+Wtpk+19QD3/j4A6NpYSz7ONpRCINLBM
	 DUpa2vn590zdXsiTEABtRRY44XPzu7EoK3f60KFenqEChgHSWXsNeIp8MfTR5B6H67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giLP95JA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A859C606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 11:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giLP95JA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235F31F000D9;
	Tue, 29 Dec 2026 11:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544549;
	bh=DRRzkpQ9zEl6/npOmyZcwWpnjpDdzbTCoM2AjYDU6tE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=giLP95JAgyH+DEt2V6fBxZ7MW1zdM5V0pCXAwXun9s3VBADrv/nKkmZVWqGC2c0Qs
	 Tz/ds2VKN0WAIHDRe2m1s0z5KNBpuxgELJSasPzcGlobG9NXtJv5mOez3Ysdgcnhsw
	 JfNulNhGXF7/bb4rwi4NCNn7hglB6qjrljUE9sv3dhf/l8fW4vsqWUlp8Frdng5usK
	 /omN6fMrvnC8DrQcAzaXKTndcOkFKeOEeNz4BS2r1Rtm63qZGSopJZOD9fRCt26Bql
	 KZ1eeA65F00en6OuBdlr+6lCWe2BNdduVbfXrlQk9NrW/Hw0K79m1i4xrBGPhrhZgs
	 iHyHjJf1Zvfew==
Message-ID: <sashiko-outbox-291436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: af_alg: account skcipher TX pages to memory
 cgroups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261229113145.3637415-1-shawnq1@163.com>
References: <20261229113145.3637415-1-shawnq1@163.com>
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
Date: Tue, 29 Dec 2026 11:42:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: af_alg: Fixes trailer cites wrong commit ffdd2bc37895
--

commit 8291ecd15ef0183bc61ff168a1b7cff83c7d8157
Author: Shawn Shao <shawnq1@163.com>

> crypto: af_alg: account skcipher TX pages to memory cgroups
>
> AF_ALG skcipher sendmsg() allocates pages for TX scatterlists with
> GFP_KERNEL.  A process can retain these pages with MSG_MORE, but the pages
> are not charged to its memory cgroup.  This lets an unprivileged caller
> bypass memory.max through the allowed AF_ALG skcipher interface.
>
> Use GFP_KERNEL_ACCOUNT for the pages so memory cgroups account the retain=
ed
> TX data.
>
> Fixes: ffdd2bc37895 ("crypto: af_alg - Remove zero-copy support from skci=
pher and aead")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?  Commit ffdd2bc37895
("crypto: af_alg - Remove zero-copy support from skcipher and aead") only
removed the zero-copy branch and unindented the existing
alloc_page(GFP_KERNEL) path, which can mislead stable backport tracking.

The unaccounted TX page allocations go back to:

  Fixes: 8ff590903d5f ("crypto: algif_skcipher - User-space interface for s=
kcipher operations")
  Fixes: 400c40cf78da ("crypto: algif - add AEAD support")

(or 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code") for
the consolidated helper).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229113145.3637=
415-1-shawnq1@163.com?part=3D1
