Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873496;
	b=i4OFtEAJ7DqAmj/ecUdaGqMBe3wIANFVp/8NncDpW1dh/4vXjB2lhbc+n8FRgaHA2dQ6
	 G06qmWczUg/cymmGei4vz+yPrsFgSVQDyMYk586HkrsfivtU8QYphu57s17Sqp1HWwSVE
	 hFOL2/kdUAAR0AN+Q3KfvgoaZxY745f3u/o7ZybqBbJ2fZmpJpBVhJDvBFEbrRKK2s7Wh
	 T2/LYuRRYrj2VuXn4DkVoqy6PWK9fPPBsCwNdUFU2QUaUCdtS+vV9U/8aDfL2LFWtkYgE
	 Y1qaTmGSbhrPa2ymofUBwhCIS4PMYmODUzHKhzxZsIC18xhMElfFxuQwCsEfkv5kUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sGZXeYSa79EcgPWo00Is78z15IYpCNLZEBTdMLtIaVk=;
	b=AfN1Xu/oANlUPzkbFHgQocREz8Tkm8MmR8ESZg9Y9Lwx7eL7RSOfDwKqWpf0R3DjGn+l
	 uWJfyEFeTmjDp3Ot6cCZrd03r+g9LDO5dnjwXmav/DzsB6+FI28xMMco1ilVSXeTrU/dh
	 +TbhTCkx/3T3rFzw9khLRSuxhQfnFMVlaTqv2dbDomQp8iQnL2QP/Hl7XVY2wUp7XU5eH
	 iRWJuqFOezHMvo4ZLq8/APeb6bb5zgT71FdBXx6g7Gk8tLIck19ww2dBePfJdAr8wQ7T+
	 YZOEwVmj+0dKzCJUp/FYSM3yFN/Xm8hnbcAGgb+7LbYTsNki/JSaoRIav3IetDPGsNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5xP4l7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF18606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 03:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5xP4l7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489941F0092B;
	Thu, 10 Dec 2026 03:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873496;
	bh=sGZXeYSa79EcgPWo00Is78z15IYpCNLZEBTdMLtIaVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m5xP4l7wyARJJJWwd4tO2v6G+2NbxArZbaSzT+xL2sT79idSjQVajPZ6AcNzZ20TL
	 xukKLZ9mxC392qV3h3ia/QmdYuWU451McgYGhBkN2+9bBpw1wlryV1epFlp3IdOyk+
	 AYu7hIup92K4DcTdbnIiBIoVlvNmNozB9FMNWamG6CYkkBhGDKxv9CwTY+MUXd2Mgt
	 fQCCQyBaZ9CJ2DMMd0ieLMhORmvXAgk6KvtK8fVeWfaeE2Bv7g1Mu9zUzZhnKS7dAR
	 qi+wn+H4xbHwoTBPU3b0Kt+/OMDSJ4W6h4+6J22VPa67Q9nInDzqKt+WgfpNhl0E0I
	 oiPUqzi4sgy0w==
Message-ID: <sashiko-outbox-260079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: geniv - copy the IV to dst for out-of-place
 decryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <z2ad0nam@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261210031103.5032-1-z2ad0nam@gmail.com>
References: <20261210011930.3397-1-z2ad0nam@gmail.com>
 <20261210031103.5032-1-z2ad0nam@gmail.com>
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
Date: Thu, 10 Dec 2026 03:31:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: geniv: Fixes tag cites algif_aead commit instead of
  geniv commits
--

commit a558b6bdab1b278ee37ef99afaa537c4ddb5969f
Author: Sanghyun Park <z2ad0nam@gmail.com>

> crypto: geniv - copy the IV to dst for out-of-place decryption
>
> seqiv_aead_decrypt() and echainiv_decrypt() pass the IV to the child
> AEAD as part of the associated data, so the child never writes
> dst[assoclen, assoclen + ivsize). For an out-of-place request nothing
> else writes these bytes either, although they are part of the output.
>
> Since commit a664bf3d603d ("crypto: algif_aead - Revert to operating
> out-of-place") algif_aead decrypts out of place and copies only the
> associated data to dst, and recvmsg() returns the unwritten IV slot to
> user space. When the result is received with splice(), dst is a page
> allocated by copy_splice_read() without __GFP_ZERO, so each request
> returns ivsize bytes of the page's previous contents. With
> init_on_alloc=3D1 these bytes are zero.
>
> Copy the IV to dst for out-of-place requests. dst only has to hold
> assoclen + cryptlen - authsize bytes, so make echainiv_decrypt() reject
> requests shorter than the IV plus the tag before the copy, as
> seqiv_aead_decrypt() already does. The child failed such requests with
> -EINVAL before.
>
> Before v7.3 any user can bind these templates through AF_ALG. Since
> then they can only be bound with crypto.af_alg_restrict=3D0.
>
> The problem was found, and this change and its tests were prepared,
> with the help of an AI coding assistant (Claude).
>
> Fixes: a664bf3d603d ("crypto: algif_aead - Revert to operating out-of-pla=
ce")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

[Severity: Low]
Should the Fixes tag cite the commits that removed the out-of-place IV
copies from echainiv and seqiv rather than only the algif_aead commit
that re-exposed the bug?

Commit a664bf3d603d ("crypto: algif_aead - Revert to operating
out-of-place") only resumed out-of-place decryption in algif_aead
without touching crypto/echainiv.c or crypto/seqiv.c.  The missing IV
copies and removed authsize check in echainiv_decrypt() came from:

  Fixes: 5499b1a7311f ("crypto: echainiv - Fix encryption convention")
  Fixes: 5964f26c9f60 ("crypto: seqiv - Replace seqniv with seqiv")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210031103.5032=
-1-z2ad0nam@gmail.com?part=3D1
