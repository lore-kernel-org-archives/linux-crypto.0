Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008044;
	b=3pUBJARI+P73xAvPdhfEyBROhWxqsjtxsWaKFRsLhfPLuM4q+5fwZgIAlni4BtrCkm1O
	 rXWClh2Po7hCUC/UzBZNJqWoP85OaAp0+SW3f7q7CuzPILIb1kEkHPVARru+Og4EhMNkn
	 hG5MO3wLF0mungMZXTmY+gC75lFJQkpfxcLgrkBXYhKF5pk28Jkoci/2iwxCKulGk+/Ih
	 dcCwavWVpr/f/DRpqRG+ddYt3AIHOlPfm2f9Qgf1huVZDlQWm6gt8dEFQfdxqY6NTv+FS
	 lHlfrl83oF5lknnFRmpvl5nxaPZaZfaVylDCibVBCo0n6ZZIBmUCgaRFv3TXhrlQNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y8rD/CHnb94aDl/OO/FWuKM9dSLNC8yfJ3KnIs37+0g=;
	b=ForrJHbxpEA21UEvaCXiBt+N9lEWExy8OKO1fVvLGocloD5DkVUy9m/1EZ1ZQcDeEevJ
	 HfAqueHNitlUjRQpsKkznJ1qsuN62pcJGK8Y2F5Q5X6/RNhDQb2B1NNmPYbinIjlXfS2r
	 +FXvB1HDyYZWE4Ow7mclcY1VXPy9XRozZRxweIworaNkEfSle2LOn5S45rT19O21aooe1
	 xpxTt6C2rObJPHmwJqSDRzGs5tYHpshOLkfazeeB1feMOPhS/cpidW0ucIt5GgaUZaWI7
	 eU0TN2Mx+SjVG9ZrVN8kBqUQkIx+5xxnbjadWTlMmiTKxU3Le1ycUD65VEtPrBcDp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKi8Scec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D36606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 16:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKi8Scec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74C71F01562;
	Fri, 11 Dec 2026 16:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008044;
	bh=Y8rD/CHnb94aDl/OO/FWuKM9dSLNC8yfJ3KnIs37+0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BKi8ScecEklrndRDmpvVM0l9F8ML4ZIflmOC4IzUIKCrdifS8gATMB3Dl013vVZm5
	 njqWJoH8IwckC/1O0M7w9tDhCupHxtsrosrj/xwFIKexMgnt0qCVhr9zttcpQtJyMD
	 Jeg8CbYkNpeSAv/Tt2auJLQ/vcpGjgLTkRDxQjUlWpq/krBKBY/Daex5ib742r5rZS
	 Q99tR3oDOz8gjxMzg8+M+vsJdwNhBYBITMvYv+g9Ew8QbZ1YVvnRDnI4Yr9V6pXsPi
	 VCZi6vJQLNbk7+UUIgLV0ymktMIvmcnhVtXTrlAgrwaydTf1PLaZ5v7aGMpWfJ0V8u
	 8ZlfGBgqZD8nA==
Message-ID: <sashiko-outbox-264016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: af_alg - initialize first_rsgl table in
 af_alg_alloc_areq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>
Cc: "Stephan Mueller" <smueller@chronox.de>, linux-crypto@vger.kernel.org
In-Reply-To: <20261211164611.186502-1-pointerliu@126.com>
References: <20261211164611.186502-1-pointerliu@126.com>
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
Date: Fri, 11 Dec 2026 16:54:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: inaccurate qat_alg_skcipher_blk_encrypt() example in
  commit message
--

commit a0dfd77493361a0a71bffe5ba05dacbbd745e090
Author: Zizhen Liu <pointerliu@126.com>

crypto: af_alg - initialize first_rsgl table in af_alg_alloc_areq()

This commit initializes areq->first_rsgl.sgl.sgl as a 1-entry scatterlist
with sg_init_table() in af_alg_alloc_areq() so that it has an SG_END
terminator when af_alg_get_rsgl() is called with maxsize =3D=3D 0.

> Any driver that counts or maps req->dst via
> sg_nents() without an early cryptlen =3D=3D 0 return (such as QAT
> qat_alg_skcipher_blk_encrypt() or Nitrox nitrox_aes_encrypt() on kernels
> prior to commit 7524070f26d8 ("crypto: af_alg - Drop support for off-CPU
> cryptography"), or a cbc(paes) provider) walks past the 17-entry
> first_rsgl.sgl.sgl array into trailing struct af_alg_async_req fields.

[Severity: Low]
Is qat_alg_skcipher_blk_encrypt() an accurate example here?

qat_alg_skcipher_blk_encrypt() calls qat_alg_skcipher_encrypt(), which
returns 0 early when req->cryptlen =3D=3D 0 before calling qat_bl_sgl_to_bu=
fl()
since commit a3af11399aa2 ("crypto: qat - do not offload zero length
requests").

Within QAT, qat_alg_aead_dec() is the path that actually reaches
qat_bl_sgl_to_bufl() and sg_nents() on an empty dst scatterlist when
decrypting a tag-only AEAD input, so citing qat_alg_aead_dec() instead (or
dropping the QAT skcipher example) would match the driver code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211164611.1865=
02-1-pointerliu@126.com?part=3D1
