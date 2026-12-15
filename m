Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317751;
	b=EXWkfqKlXRiXFsvx6kLJqU8t8RYmjU8CNY/zFp4k5hpWwIT45S61Ni0UrhApF91HxuFB
	 8xtz4DRm2UkUv6d2hfVRHvZi3ziwjtblHLkJb6mzZqyvWGz8kwQyWKyHZcUaLINizdBdy
	 KLMwINN6kJHqGdq5m7wvTxaMma/0T3tymnmRdKne7F02mE3NCEIgeA3Rfg6K7UdBSBabc
	 VVLA6/yvmv7ISIT2nvRRvDK0cRsqJaEqU+DGbNfSVQ38iXqyLHHWwQU6xJasXNgIepT/9
	 ZEt7A2NWx+2V82kW5Tio/ne6QP4mfaH3wGXLhdrsRyvAcXriT3Yqmz0DqHfz+FZqDHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PREZt9Ss9w5eA6ucrN7W5aGJErv73ngYoOmmEED0iFk=;
	b=obbRT3M2MijKXQ+rsdlNa4jkINQNeIyHaHyBjyp8HS75Fldy1x9KoFMK2o/1jsXYb1BL
	 kGt8Y2A60dhF14MBC3CPW4Xid0CoK0nPdJJslWOEBXJmybDEA7+CEdg6f1AuhNjrewZnb
	 k3rGmJFo3Ooze9duRuncIaooGQ01a+1fKJ0nLU2MpdQ5XjPRtlctQ687tUbJBY1dJqUP/
	 dPYd28Fckhzryh1hGFc/aT11YP+olEVPb+79z3Rz5spQfpqKFV1fi0TQ5eBHeZ/hbVR7G
	 H4gwvg6VmqA47f06p1vRsQ/Gp9DaY3Xt73V3q8/75kJyq3Io19nbE1STmdw2FfGa/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTCDUi6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054FC606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTCDUi6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005061F00936;
	Tue, 15 Dec 2026 06:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317750;
	bh=PREZt9Ss9w5eA6ucrN7W5aGJErv73ngYoOmmEED0iFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RTCDUi6IPpAYu35flcqpxZ4M8SVVYnadRKfzsdGMd/QgXkeQYEdhfKZuSyrZt1Xxm
	 GyBHlKAUiOJBOmCEh9pHOQmWSbM/iHRRJmKPCk08/GQ/Awi+pLCX5TDB885ud5w011
	 Fw12UsBego/JpKJ32JI4wby3z81Zxr3svT8Y3psAZppx+SxpfhnCtwfhRqkXRWHev7
	 snr7wMhkBTHsxOv/uDogla5kLg4/cmZTsvJOwhw+8MtlyyuVc1kVizHGLG9o6aYC5A
	 pXIJ9sZ3IS4fRbYx3rHfndaaGYsXp349cyHmAlt7UdyRKQP1sx0ZKh6GOO8vyGtchM
	 QnCSW7+H3ta9A==
Message-ID: <sashiko-outbox-270090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] crypto: zstd - call zstd_end_stream() until it
 returns zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamad Raizudeen" <raizudeen.kerneldev@gmail.com>, terrelln@fb.com, dsterba@suse.com
Cc: herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
In-Reply-To: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com>
References: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com>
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
Date: Tue, 15 Dec 2026 06:55:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: zstd: missing acomp_walk_done_dst() on
  zstd_end_stream() error
- [Low] crypto: zstd: duplicated zstd_end_stream() dst-walk loop in
  zstd_compress()
--

commit 43cc7e2f39e683a6565ea61844b2430ffd7a1602
Author: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

crypto: zstd - call zstd_end_stream() until it returns zero

This commit adds a loop in zstd_compress() to keep calling zstd_end_stream()
across additional destination chunks until it returns zero, returning -ENOS=
PC
if the destination buffer runs out.

> diff --git a/crypto/zstd.c b/crypto/zstd.c
> index 76bdaca327330..af011de06273e 100644
> --- a/crypto/zstd.c
> +++ b/crypto/zstd.c
> @@ -179,10 +179,39 @@ static int zstd_compress(struct acomp_req *req)
> =20
>  	pos =3D outbuf.pos;
>  	num_bytes =3D zstd_end_stream(ctx->cctx, &outbuf);
> -	if (ZSTD_isError(num_bytes))
> +	if (ZSTD_isError(num_bytes)) {
>  		ret =3D -EIO;
> -	else
> -		total_out +=3D (outbuf.pos - pos);
> +		goto out;
> +	}
> +
> +	total_out +=3D (outbuf.pos - pos);
> +
> +	/*
> +	 * zstd_end_stream() must be called until it returns zero: a positive
> +	 * return means that the rest of the frame is still buffered inside
> +	 * the library.
> +	 */
> +	while (num_bytes) {
> +		dcur =3D acomp_walk_next_dst(&walk);
> +		if (!dcur) {
> +			ret =3D -ENOSPC;
> +			goto out;
> +		}
> +
> +		outbuf.pos =3D 0;
> +		outbuf.dst =3D (u8 *)walk.dst.virt.addr;
> +		outbuf.size =3D dcur;
> +
> +		num_bytes =3D zstd_end_stream(ctx->cctx, &outbuf);
> +		if (ZSTD_isError(num_bytes)) {
> +			ret =3D -EIO;
> +			goto out;
> +		}

[Severity: Medium]
Does this error path leak the destination page mapping from
acomp_walk_next_dst()?

When compressing into a scatterlist destination on CONFIG_HIGHMEM,
acomp_walk_next_dst() maps the page via scatterwalk_next() and
kmap_local_page().  Jumping straight to out: without calling
acomp_walk_done_dst(&walk, 0) leaves that mapping active and unbalances
the per-task kmap_local stack.

> +
> +		total_out +=3D outbuf.pos;
> +		acomp_walk_done_dst(&walk, outbuf.pos);
> +	}

[Severity: Low]
Could stream finalization be folded into the existing outer dst-walking loop
instead of adding a second loop here?

This loop duplicates the acomp_walk_next_dst() call, -ENOSPC check, outbuf
setup, and acomp_walk_done_dst() from the main loop while leaving the first
zstd_end_stream() call outside it.  Handling finalization inside the main
loop before acomp_walk_done_dst(), similar to Z_FINISH in
deflate_compress_one(), would remove the duplication and keep every
zstd_end_stream() call inside a mapped destination segment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064546.1700=
4-1-raizudeen.kerneldev@gmail.com?part=3D1
