Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994300;
	b=vFOYoq7N0JnHi3/WWFQ77rPbbF+2GMrJwMo1uVJJk01F1TfShHIbfMa/Y+62+XZKrj+o
	 PalVxLjvvEPKovQ3eAaiPfm3r36HgIZSorwaw0+kdsNOYnT2SiibU6N68ZNli6FuIaoII
	 szTe/JqolVffWZH8yyNADLWh6lNcV4I2XTnSKMLcqjUTsUBoDc2DU3kBruQsnrXwIFmZi
	 P3KRC6TuEcIyQy+oDHkNJ0q4IWCsStx0yMFdKg+r8PNVqhsAlRkT68w1Ocj+YAZp/LIlU
	 REFi5b1e1aMjy0xHbAxKIP+vojLcL22lsCuWYEqpB9AfrH8xwiA4BGItCzrbNWK8fAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tArOrUnSkk4W0i0sNKWOCZ/BU5RQTNG3fFZJmA4bFz4=;
	b=LVMHvZALAi5aIjUlN3krz+npJodtW2OAaFtIwxSjSiEjKDk3VX9BWNRhJRhwYd6jZP9N
	 LORtjnVM1hKNX1391QoVVLuUuB8HPyTwhIReCJx6zDDsc3R3VdeKJ8phjXhSmUzTsEnNa
	 alLPeEyHgZUrLpa+eB0D5M76jkRSWw77g6ZHZbwg9WrMyGCt50O9rT0iVzkojdJM3FNt0
	 hKiEMVoYaHe/8zvQPJhOS3Y7lXfagBkOsH67i4MRVq7Cpfz8lLhLqDjGfS5FU//tM1jTA
	 hwLr75EmDmn+z0jnO9zBsD/X2LT8aIEaU6RMBfysBINinv8FXyTqnB18ExS6JXhLrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOoFz8eZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D8F606A330
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 13:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOoFz8eZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614EE1F00A10;
	Fri, 11 Dec 2026 13:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994299;
	bh=tArOrUnSkk4W0i0sNKWOCZ/BU5RQTNG3fFZJmA4bFz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOoFz8eZkfnhZrFr4xdguEsEagnnyDIw1M2tnD9pMDO7jsGcWUlK55FwxD/O41pz9
	 xa12iyusQKFsOCXKmtkORCneFXXrx0r+5te6VEXb5jfZeW/OCykfghkRKMvmDgKqu/
	 VswNvjBpKkVoWt3okPx0KMsonXBKyc5Uq3AE2NWTGzvKE1wBuhBPzEpW4jet55nuzt
	 cY2BXzxoQECoS/caJE2Urqadvi3tk0nANjJeuwStuu7EfCHj/L+FHLRhgZfYOh9j9M
	 4RADCpXDIgsOGwSsANK+gUdww9CVj6P6ApuqMwZRCjXnkn7GZYMDDBldR1Iq1mrK3W
	 6KRA7eQvafoEw==
Message-ID: <sashiko-outbox-263461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] crypto: hisilicon/hpre - fix missing DH/ECDH
 public key validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Zhiqi Song" <songzhiqi1@huawei.com>, "Longfang Liu" <liulongfang@huawei.com>, "David
 S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261211123131.1396122-4-rc4d5a@protonmail.com>
References: <20261211123131.1396122-1-rc4d5a@protonmail.com>
 <20261211123131.1396122-4-rc4d5a@protonmail.com>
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
Date: Fri, 11 Dec 2026 13:04:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: hisilicon/hpre: commit message contradicts
  hpre_ecdh_msg_request_set()
--

commit c72c418fcf624a9995440c0d3c5e614ebd825d0b
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

This commit adds peer public key validation to hpre_dh_compute_value() and
hpre_ecdh_compute_value() before submitting requests to the HPRE hardware
queue.

> - net/bluetooth/smp.c allocates "ecdh-nist-p256" for LE Secure
>   Connections pairing and performs no validation of the remote
>   device's public key before calling compute_shared_secret(); it
>   relies on the crypto_kpp backend. On real HPRE hardware this call
>   fails before reaching that point today, for an unrelated reason:
>   hpre_ecdh_msg_request_set() requires dst_len of 2 * key_sz for both
>   compute_shared_secret() and generate_public_key(), reusing
>   generate_public_key()'s own sizing requirement (hpre_ecdh_max_size()
>   documents it as needing to hold both x and y) for
>   compute_shared_secret() too, where a raw shared secret only needs
>   key_sz. compute_ecdh_secret() provides exactly key_sz, so it hits
>   this on real hardware. That's a pre-existing bug, not something
>   this patch depends on or fixes. Once it's corrected, or for any
>   caller unaffected by it, a peer can send an invalid public key and
>   force the resulting DHKey to one of a small number of predictable
>   values in a single pairing attempt.

[Severity: Low]
Is this description of hpre_ecdh_msg_request_set() still accurate?

Commit 5184debe075b ("crypto: hisilicon/hpre - fix ECDH
compute_shared_secret dst_len requirement") already updated
hpre_ecdh_msg_request_set() to require only curve_sz when req->src is set,
and added bounce-buffer handling in hpre_ecdh_dst_data_init().

Because compute_ecdh_secret() passes a 32-byte dst_len for NIST P-256, it
passes hpre_ecdh_msg_request_set() and reaches the unvalidated ECDH path
directly on HPRE hardware today.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123131.1396=
122-1-rc4d5a@protonmail.com?part=3D3
