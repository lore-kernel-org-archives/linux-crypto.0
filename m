Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017134;
	b=RNGLcfhtDI1D3+ZDO2UahtWOzcQy3hTTAPKfmG3GsX/IxodOeXOlzyK95/OR9+AJVVUo
	 gPzG6z4Wyj59oglVjD47DkWhHE3fhwfcOGrq6BE8UBr6z3sF1H+Izjs+Y5PdpaP0MEfis
	 PbWZRGvp3TyWDEvk1WX97krSh4uHgp2FEax4IREDqwVL3gzu08HXs+lNiwlP+K3d0nMi8
	 PEJlCB98oqGtW5VeUhF1gLrOEljqWHeVLubfsh0hMTVkzZeL3PXhuUZln21gKu1s+0jEY
	 qMq8CO/MJLxYBKQQkbGbULC378AOUvOHl3NLXi04h0x8v0bXP0rHswPlU4rdipfdpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LmQQKbG7/8Cq++LDeIKrb4+Bpzg4dwNC/0eQAtgvma8=;
	b=epX3KnqKp9n1pUe17GiW0uy0+tZwVJcWAeZuqHjLWhcPZbHhdvfUqisepDaBQA338NT+
	 E1aqBTfWnPMn6T5caafh37oMyUuskmNTjvrZoL6v6kNPcUZm4LqzIka2quSPrGYOZrURz
	 JhUZht5lqEp/6vA2L2ozndS0PHz1jQU7KvNqzs4XFdv4n7o4WVRwLYki2SLVf8VHaVEln
	 On/eUc53G4d1DAG0HQllEg1h4V+rtdjzia4w+IaHceluIbHhVAhrckJK46Ah8rwj6RiyQ
	 aGNXR5GuIedAVCOku+XRB8dgENGIDg1ydEqzcWlnS1zDWJxjYCBwYftWY1bMpp8A44A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joEC92nI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44D5606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joEC92nI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D5B91F01569;
	Fri, 11 Dec 2026 19:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017133;
	bh=LmQQKbG7/8Cq++LDeIKrb4+Bpzg4dwNC/0eQAtgvma8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=joEC92nIxiU1Dn7eo1JONX/86hJotI4ewxKavoYOKZsnHG+Y2uXxCT26yGI5X2Tur
	 UVPCTplyh5mSW4/JQrbHK2DLPe6wYaVMTKd6mtzoC6JoObhcO3gaq99xID5OFptazN
	 k9qw2slAE5Ew2Y0DJxz/Q0iQHg64HqRdpdwEQMfgPIdbjKPSPf7C8kSVyx5L3/7b+1
	 EhEh5AhYNxj48e3t8wO/X85TxezANOzxdQIrgqPiXHjLuLrvmk+XD0AyxA0i8N/roo
	 fBgImfdVGduo5YNKAnyPayJOYyQYrd9wfjWd1aQ3Lytsz/zvGJnAiBSOsmCcc2ksfE
	 SjWNTvID2KmIA==
Message-ID: <sashiko-outbox-264401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] crypto: talitos - Check dma_mapping_error() in
 AEAD setkey handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Paul Louvel" <paul.louvel@bootlin.com>, "Evgeniy
 Polyakov" <johnpol@2ka.mipt.ru>, "Kim Phillips" <kim.phillips@freescale.com>, "Christophe
 Leroy" <chleroy@kernel.org>, linux-crypto@vger.kernel.org
In-Reply-To: <20261211171522.144882-10-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
 <20261211171522.144882-10-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 19:25:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: talitos: missing Fixes tag for ef7c5c854859 introducing
  aead_des3_setkey()
--

commit 9ace0f4ae42eaac241e1c59d691bb52ff5a86060
Author: Lee Jones <lee@kernel.org>

> crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
>
> aead_setkey() and aead_des3_setkey() store the return value of
> dma_map_single() in ctx->dma_key without calling dma_mapping_error().
> If mapping fails, ctx->keylen remains non-zero while ctx->dma_key holds
> DMA_MAPPING_ERROR, causing hardware DMA failures and invalid unmaps.
>
> Check dma_mapping_error(), reset ctx->keylen to 0, and return -ENOMEM
> on failure.
>
> Fixes: 2e13ce0812c6 ("crypto: talitos - DMA map key in setkey()")
> Closes: https://sashiko.dev/#/bug/linux-073ed984-987f-4960-b325-a787c4119=
f2a
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

[Severity: Low]
aead_des3_setkey() was not present in 2e13ce0812c6 ("crypto: talitos -
DMA map key in setkey()"); it was added later with its own unchecked
dma_map_single() call.  Should this also include:

  Fixes: ef7c5c854859 ("crypto: talitos - Forbid 2-key 3DES in FIPS mode")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211171522.1448=
82-1-lee@kernel.org?part=3D9
