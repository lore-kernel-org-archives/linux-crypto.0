Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843748;
	b=2K8jjecBD2qzdQfESd2WQr4kajqYNuWLa3EzxSCWxOWV4rdItwLwevVzV3uI8gGOWxTt
	 /RaxMyG7F4Prf8bfrszJAwttfTHDLKlOJUhSj64a67+EHQd8GAgQDxMrIjXnnpjQ/vjGJ
	 L1lDfrAKSpK75bfjt5Zio2tZcYliyABh1hDbt8Fajxim5XTFOa7gvaoOvAqv457UBR2Q/
	 PV/NAfWvckHY557cyt6zee+8R0/Q9Zbl9aq8/YMA7xJ79MeewRAhgldOCz5cqVZ/YZTrH
	 k9xxGketuk917LeSmdMS/DLFArI+UQi1BKl/AX8f+D0AsetW7x8RT7hkboVNoBQIuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aTuUMAurLb5a4L41IMzSAN+/8BsV7FVClMN9HarLhqU=;
	b=LXFZ1vWvg3a9pqJpziSCtxLqPcL7oUXkRGmEyN/uo57z5nxXcC3IQ16WFEr7TzJn9dOU
	 6gWJGyVhVe5j8gOrdC1Xu1HfgK4vstbgVxnUV3y36Nh9Q2gEsdEK/0DmyQBRVz4nvNlsb
	 dKzFWUzvUcscf5eCTTIj4/ys9vQTMhBQnvrZIKZq1LFP9tURyPTkKiEPTevMtkQyYhiS4
	 GVD+9XXLIjX7psBx32GK4uF6YoSf0kcwOUE0lAdMVh+2rwxgo2Hkb4cK3TaBpzrH+7eU2
	 lzPNvRLXCbCp11hTFyUFl0s0bar5uNWi2MYmuCc3n6+yRMny5djcYPsJueGSBxyWpSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+BYw+Cj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230C0606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 09:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+BYw+Cj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699091F000D9;
	Mon, 21 Dec 2026 09:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843747;
	bh=aTuUMAurLb5a4L41IMzSAN+/8BsV7FVClMN9HarLhqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+BYw+Cjj8GqSPEEpLTe5Lojh6hKlZgWRBcIyKXH0rjbb0BZhFQGyEXxCBvOYP4vK
	 goLgIRR4D5AvP/99m2HfFTz9mYY/8p4ml82v13FaHtw9/aATIqgJwIoBGGHnW3kzlx
	 E5SVyyXUW3InhILneS81eL3ZbriIESOgpoF2k9f94Rvsp0kZgq+I+ZfWis6Pi7VlVU
	 wg9+lQQnM+M1OWJdOLMad23JMb9pUrrxnLBIJDJj1Ow2HLLkgeM/jCh31bH61OcsAK
	 oRh++QcpQocooeBugUvwbOnkhZkeHxRJLxDdjhWxIcrdeMNJsYwrLXEamJdjeeb6Id
	 toGNegt8Vd/lA==
Message-ID: <sashiko-outbox-281303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] crypto: zstd - call zstd_end_stream() until it
 returns zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamad Raizudeen" <raizudeen.kerneldev@gmail.com>, herbert@gondor.apana.org.au, terrelln@fb.com, dsterba@suse.com
Cc: davem@davemloft.net, wujianyue000@gmail.com, suman.kumar.chakraborty@intel.com, linux-crypto@vger.kernel.org
In-Reply-To: <20261221085306.17907-2-raizudeen.kerneldev@gmail.com>
References: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
 <20261221085306.17907-2-raizudeen.kerneldev@gmail.com>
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
Date: Mon, 21 Dec 2026 09:02:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: zstd: duplicated zstd_end_stream() dst-walk loop in
  zstd_compress()
--

commit ddb81b025b6f2b73a2e51ebebaf0083755c9513c
Author: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

crypto: zstd - call zstd_end_stream() until it returns zero

This commit loops on zstd_end_stream() in zstd_compress() so that any
remaining buffered frame bytes are written across subsequent destination
segments until it returns zero.

> diff --git a/crypto/zstd.c b/crypto/zstd.c
> index 2a3a487c6dbb3..bd837b213acfe 100644
> --- a/crypto/zstd.c
> +++ b/crypto/zstd.c
> @@ -182,10 +182,39 @@ static int zstd_compress(struct acomp_req *req)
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
> +			acomp_walk_done_dst(&walk, 0);
> +			ret =3D -EIO;
> +			goto out;
> +		}
> +
> +		total_out +=3D outbuf.pos;
> +		acomp_walk_done_dst(&walk, outbuf.pos);
> +	}

[Severity: Low]
Could zstd_end_stream() be folded into the existing outer destination-walki=
ng
loop instead of duplicating it here?

The outer loop in zstd_compress() already handles acomp_walk_next_dst(),
-ENOSPC, outbuf setup, total_out accounting, and acomp_walk_done_dst().
Keeping the standalone zstd_end_stream() call after acomp_walk_done_dst()
alongside a second walk loop duplicates that logic and error handling.

Finalizing the stream inside the outer loop before acomp_walk_done_dst() on=
ce
data_available becomes false (similar to deflate_compress_one() in
crypto/deflate.c) would remove the duplication and the extra pos variable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221085306.1790=
7-1-raizudeen.kerneldev@gmail.com?part=3D1
