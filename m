Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552400;
	b=bCEyU7pSAqIa1ySj89Q430w/pK4m+gISgqCpP3q+Y5+Yju/ZFzGNh+cDdRU4cofGe0YP
	 1U9Ap2kUguqbfAqKk830YxERk9Zj0XqzBAYBroT+lWy5qVGjykJcnKNUHN7gHf3wNPenY
	 mveNrOn9DIQYSX2lNqHtEPqHYrqVHrLDD2uQQqpZNIRCWgQaXmnDiE2gBfuo5DmqADDQl
	 RchmZY5CTNEuZa6iRP8otyOdDpOUa3I/tv6w+PAvhmMLZXlyisf2LR/sjJHTcIk2pciiv
	 e9mzNIlnpgG+F4OeRzUbqgiMWAyJ/Cfw8iKpp2p8VIeO4yFYfPaPdT0RX9zX5IlB5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QHGgh4KqZgVfuCMuEVpIcZuobTChRBP2iO7jeH+dXeY=;
	b=EJCPn3C6k8rKNeISsN6mvh0LSJcXLs0y242wiRQ6O0hfdnJ4rlSb6hgJQXqEWzZnkpWy
	 D9GTWwaTapSfNPLJU4FKzatKv6TZIMjZZX02i39RQRVgh4rtKJfOjLXxOjGpTzxrh1Wn4
	 xL0RORuAPl7ZQJsHB74TY4nPcUeHRMaWnybOHlbsT/q93vNVTdTVn3VDGXiMFxs1FBnMd
	 QXgGFek0ZUz1zcZUmZj39q7S1zVDX/ic9fGRfXnZcQHoItFVUjYgCH3TsMZX2yupVVmSH
	 xYkdz1+CbxNEbDZGi7rH5fHdauGvesw+rVHf3lSCDXPO55lpryqFmrqvDxl43R7QCuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icv6cUbS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447CB606A31D;
	Fri, 18 Dec 2026 00:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icv6cUbS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12061F000D9;
	Fri, 18 Dec 2026 00:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552399;
	bh=QHGgh4KqZgVfuCMuEVpIcZuobTChRBP2iO7jeH+dXeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Icv6cUbSylVu7kCldZil7cj6GDl83req3V85WRSpuGaCGbvOHhpYF2+X/Rucl5Mop
	 VlOcYKHn7i0hH6OAGGOHguDv/g2zxtGnbCGs97Cz1KesbFG4yxWwUZFkSKW+zTW4PS
	 Bo6JSZ1s+MdavUHrSjvxRRZQEjBEfozWxr0w+TexpYuvWuQ504FhsUp0M3BEAisZKA
	 5VIGegQTjkjL0xdBPza+GhN8N/bPAqazSaJ1clvoEhVaUBgRvBXNrDQpCiv10LccqP
	 zJbC0IMDfrX3JSHD0+3b7d/XfzH7/cg5cI1rWVeXPiNDRpAtN8i5uFW9rbRNKCesKR
	 o5JQOGUR+pZGA==
Message-ID: <sashiko-outbox-276455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/38] tpm: Reuse a per-chip command buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Matthew
 Garrett" <matthewg@nvidia.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Sumit
 Garg" <sumit.garg@kernel.org>, "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>
In-Reply-To: <20261217235106.2732079-9-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-9-jarkko@kernel.org>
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
Date: Fri, 18 Dec 2026 00:06:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: mix of guard(mutex) and goto unwinding in tpm_pm_suspend()
--

commit 38bb2ee36b1e2f1b5978f220727043527530480d
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm: Reuse a per-chip command buffer

This commit replaces per-command buffer allocations with a single buffer
embedded in struct tpm_chip, serialized by chip->tpm_mutex and wiped in
tpm_put_ops().

> diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-inte=
rface.c
> index 01c921507c4fe..436d0aa702f1c 100644
> --- a/drivers/char/tpm/tpm-interface.c
> +++ b/drivers/char/tpm/tpm-interface.c

[ ... ]

> @@ -474,7 +472,7 @@ int tpm_pm_suspend(struct device *dev)
> =20
>  	rc =3D tpm_try_get_ops(chip);
>  	if (rc) {
> -		/* Can be safely set out of locks, as no action cannot race: */
> +		guard(mutex)(&chip->tpm_mutex);
>  		chip->flags |=3D TPM_CHIP_FLAG_SUSPENDED;
>  		goto out;
>  	}

[Severity: Low]
This isn't a bug since guard(mutex) is scoped to the if (rc) block and
unlocks before reaching the out label, but tpm_pm_suspend() still uses
goto-based unwinding (goto out and goto suspended).  Per the Cleanup API
convention, should this use plain mutex_lock() and mutex_unlock() instead
of mixing guard() with goto in the same function?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235106.2732=
079-1-jarkko@kernel.org?part=3D8
