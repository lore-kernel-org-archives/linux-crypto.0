Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847127;
	b=kKxQNY6Nvfn237gZPuC2bu9NMyt6jOtNDA3ZsZUsI3k0jiXMIDRj9O0rw88wTPzs95z2
	 bHF1pr/5b8CMwfzBCCoxhayUwNH+qi3fTIEBjnHk3GJGWLgoQL1MxrUud6kpWkZW02O7H
	 64SUMIGrev7NdC4+p4iSNtg9v6MNvVOFqcN4Fu4aFFUg2wPkB4M0l9kJjkK2EJqs3oEaO
	 VXUITg48ctF2hsiB6zwUrC4RwCt+5nLGWx4CkObjO9e/jDpPCr3YAcL/zinRMCePaZf2J
	 5dk1YJHpSyyTcPXtgKPVf6F+g4bqI9J8sOiuc9HPhLiSBFFxckuDzSs7eofPaPwbHqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rtqVkaijokIVrCivQsb0npndMcykpyJO7lPKdAkGq0Y=;
	b=CQOy1PhwFLMTGdAZUf1a1J0c84bdp4geXvCkoEhiuV4D8j42BPBZVFSeJBNsSsaN28Mc
	 ez+DubQjP/cUmXuWsdK1FOxLK33llq9QyYhkywsvBap7xb9B8A3glrvaScSqDlkN+ojWa
	 1Sk5n56s16OBrFd2GLinWyqUZcP3SR+sKa0O++29qOfnnbLR2jgYrYZJsuQ9kLSNqd2+/
	 Yl51hLkVxg3QH+vhEQclKxKSrqSCnsKajIPRH8uvsN6AniblQAHDr2hmBni0V8MofNHgy
	 TzAKYX/DLvJN5j6A/2uor4AiLip0pAZFasQ5TKEb0pM4B4vtZdQrGAzcpg0ug1Tyihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1o7nEIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C20F606A31D;
	Wed,  9 Dec 2026 20:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1o7nEIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C761F0092B;
	Wed,  9 Dec 2026 20:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847127;
	bh=rtqVkaijokIVrCivQsb0npndMcykpyJO7lPKdAkGq0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M1o7nEIuAE2zWsQayNWjQpmZG70fOd7njgWZlK+kiSonH7t16Oi7N5MCjLMiOOHEA
	 9snFjyJazz1Y6EWhxayVeaxvO5Ng/TQCD6ZSLMJvF9x3RhFQN/gm9sZSWFURRiVMLy
	 Ilkz1VmSmCYVODPdjqpu8uE9+ixXH/B3JfQF/1U0Ti3vB/JOAVZrtpTCxZ5evkPB8E
	 K7+rHFdM523eVmEOcPE2D867S8AS1A4D9dH8zKf4LE+1K90lhQt3r5GG9ikSqVCIvZ
	 aeCD5GwddubfAcCdtkcHSsNODVMSlticamU5W2b5LuzMuyWscKIwowap5Ped9mnpIs
	 NW/2RIhDR9qvQ==
Message-ID: <sashiko-outbox-259592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] crypto: qce: Derive input prefixes from shared
 DMA mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-5-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-5-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 20:12:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: qce: qce_dma_sg_prefix() forces contiguous kmalloc
  via sg_split()
--

commit b744146f02a1eab2e013212f721d602808b7199e
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Derive input prefixes from shared DMA mappings

This commit selects SG_SPLIT and adds qce_dma_sg_prefix(), a helper that
uses sg_split() to construct a byte-bounded scatterlist view of an active
DMA mapping for in-place requests.

> diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
> index d6f2fbdd0713d..957bb9973310d 100644
> --- a/drivers/crypto/qce/dma.c
> +++ b/drivers/crypto/qce/dma.c
> @@ -160,6 +160,39 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struc=
t scatterlist *rx_sg,
[ ... ]
> +int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
> +		      unsigned int len, struct scatterlist **prefix, gfp_t gfp)
> +{
> +	struct scatterlist *view;
> +	size_t size =3D len;
> +	int nents, ret;
> +
> +	if (!len || mapped_nents <=3D 0)
> +		return -EINVAL;
> +	ret =3D sg_split(sgl, mapped_nents, 0, 1, &size, &view, &nents, gfp);

[Severity: Medium]
Can calling sg_split() unconditionally here cause high-order allocation
failures and unnecessary overhead on in-place requests?

sg_split() allocates a single physically contiguous array via kmalloc_objs()
sized to the unmapped physical scatterlist count, even when an SMMU coalesc=
es
pages into fewer mapped_nents.

qce_aead_prepare_dst_buf() builds dst_tbl from chained order-0 pages via
sg_alloc_table(), so a fragmented in-place request with over 128 entries
forces a multi-page contiguous allocation in sg_split(), risking -ENOMEM
under GFP_ATOMIC or reclaim stalls under GFP_KERNEL.

Even when the mapped prefix already ends on a segment boundary, sg_split()
performs two heap allocations and five scatterlist walks, including physical
field copies that bam_prep_slave_sg() never reads.

Reusing sgl directly when the mapped prefix ends on a segment boundary, or
building a chained sg_table sized only to the mapped prefix entry count,
would avoid both the high-order allocation and the per-request overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D5
