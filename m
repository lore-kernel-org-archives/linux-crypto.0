Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456156;
	b=dGwUb2kBW7uXcuAJQ+dddk0gnjfRXLzheGJGvx8LHe0KxZ+xozql48WDxhfX1xhp2XN6
	 Nz8VLT1Ksrpr42CgAB6NAqBUFuFmFEnNMN7ULQLr7lgmNK2fhgIDsjPcRWFhCVs/BLY/U
	 xreTG0gplmN/K2W0prD8foJfdRY/gRmjMakgWP9c7Hl1DFd0e5lZjKhFvfeKpeFJvGKry
	 rcTt7c2CvSIrAgR/e98oEp2mRv84Bk71r5CkdxBUq9mrz+rAEGSBUrGELUz7Rd1RC+qsu
	 BqHLvhLCC2+mH8AoNq9nAUgX9vW0KcQGuImJiJhHV6J6IAhj/afiu9iHzdCZDnUbznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W6DyuVb8XxKmQEp67UJr/QRcB0dAgej4VmD8fWzIbwg=;
	b=L10hw91ArFYBzq+sWyqd1dtGyjTq0dGnvJRNaJ04rVIK+AdKLpRpYuQWTK6bLkQxVDH2
	 lDca9MVaqPEJcPn7otsEGh8EXgI3XWBauiDPIgdlp3HGbEyfrmkoFdBk6clDg/VaOaOa8
	 CWeh83PKdtuidYEsgVpyY9fcm3034aaEOb4Xx2XZHOpEnu1BrLeWOjfmmcpgjiu+BVCz1
	 gnUu3xXg64heUeiTvp4RTsPKOljYsUZ7MRnxGMk+3SwNcd9fRST+nyunZNHFgzZNzi7TX
	 MM/tsk1WR+90CbDq39kKDqT85XEFqENojbWAAQgeUD0OrCjFw++jdq5dS+Lr7mrOOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giA8CMW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264F0606A69E
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giA8CMW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C7D1F000DC;
	Mon, 28 Dec 2026 11:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456156;
	bh=W6DyuVb8XxKmQEp67UJr/QRcB0dAgej4VmD8fWzIbwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=giA8CMW5fyagCFw0SUM/yzdVaMY3TVL2NkPT6vPKR+DXwngrednRH+XJfZYSNMax4
	 UDlWbJoPnWdeCDVUY3wmaUPLflTVQNAefbSz4hVUjTYmH291+XO9NO4VtDKXLCAB6d
	 E878qJIc4Q4aeikxcdcAa4RSan2OPMsU0BzqT3bM2b8q/twLcVjO+vTllJ3obNe1rq
	 7HAn4IFShBT0LVd8pTXl2bdi6USL04hN0cEBPPZ9hBFJjm34ilJQIt/rXL27TvObVt
	 PSXfeLSZiBlUcBM2loAYONDep5ZL9WTeybAeJQ6Xybz3xnJID0DXq65oj2N1WeUBDx
	 iUd5JI9PA+tBA==
Message-ID: <sashiko-outbox-290276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/25] crypto: sa2ul - propagate DMA transfer errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-18-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-18-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:09:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sa2ul: missing Fixes trailers for DMA error propagation
  bug fix
--

commit 181147880956b6955e847db472068e8f4a331306
Author: Manorit Chawdhry <m-chawdhry@ti.com>

> crypto: sa2ul - propagate DMA transfer errors
>
> DMA completion callbacks discard the transfer result and process output
> metadata even when a transfer fails. This can report failed cipher or
> hash requests as successful, or an AEAD transfer failure as a bad tag.
>
> Use result-aware callbacks and return -EIO for failed or incomplete
> transfers. Skip IV, digest and tag processing on error while preserving
> DMA cleanup and completing each request once.
>
> Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>

[Severity: Low]
This looks like a bug fix for the skcipher, ahash, and AEAD DMA completion
callbacks.  Should this include:

  Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
  Fixes: 2dc53d004745 ("crypto: sa2ul - add sha1/sha256/sha512 support")
  Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D18
