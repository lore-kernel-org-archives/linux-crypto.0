Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261674;
	b=vhrK/WPQyep9RrZvsYJrYFQlrrI24Dx829+qpAgZgbh5ULeTXE9F+PZcefd9VHfLUQ7F
	 c04LussAIx4XpN9PKLKVfBKS8Smwu04Znrt4ymnREUbRD0TtWKYABEjKcKdifIQvViKxd
	 FA/nDQcf9YOVmWaxiGUFEUB0/R/yyvPEqDFIlCO/ARe862gzZdrdxt8vJgmQA+ZRs8fvV
	 nGTgron9UsMmiLsMOdrRM/t4SgXG8k6VPMScIOeLICni/DRa0gadpKvSQ+7i5CuzOtLVJ
	 vaZtVxN3+9937jRHc57AEVK5uj65UJIoMoe/JyJEy6nHNYywBBu53nZwW9qJSU9LpTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261674;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W5EtEqb5I5vfmzHW/w0VL2diHA7C4xjk3XQ0pxjPeQA=;
	b=QNsK9NvNtpLWSF8237NSvW/CgA8FFwfYEG3dg3ab9obeOY8FBsLsCKVVIfTfSi4huCHK
	 xQBUvvnA6laiSlSWb/kF7rGRj+2o77Ax5sRkgSPlClBadO4Uip1PEecgqI8fJXDGhZENa
	 Q/bHRggM9urQ74soWy4BX1kVEw62kZqrgODjUv+Um2ynojNgQkVvCSM33YPWQEhGWrDWs
	 vStacoUTiz63gXGQEbmH0pP4NWjU37O5dAnTtYMxaOJ+lW6bCnWwWx9WS/njsJLid6qte
	 jzb6j9ETUQLeRAK4gMY6uMkENz0eZq2ddoSNjcwITJz3AvOvCNaYEFpofSqVOoKRJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ng7FNoyu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45594606A31D;
	Mon, 14 Dec 2026 15:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ng7FNoyu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A871F01564;
	Mon, 14 Dec 2026 15:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261673;
	bh=W5EtEqb5I5vfmzHW/w0VL2diHA7C4xjk3XQ0pxjPeQA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ng7FNoyupGNW9HMm5taGFLVIJ7e9M0UeHcN++2MzO6tVRQaD4fDVRMpmz+UjLvkzf
	 kCIkA0VUhkcKnxtfvVD5ErZaNGxNHxJ2qxMF2MDOdBPhSICgDvxtkc/rb02edMYV/l
	 tsFkq1Fe4bwrKdVqtsx6dry/+R/JciYAgcJraK85yeFjSf0MSVz0JYpqOn3xCAMQH5
	 WbhTuPYvJJgSWgXPDJUW5K4YkUYDCR4uWwb0ny/+d3MLGR7crp9DkZ9FYFo3nrQUge
	 mk7axHf57VqtLdlVKU9RyP2av3ep2MG4wmu3YY0J1qyjhLHkiu39uFmorsGgShenhG
	 Ssi68LMoI0hHw==
Date: Mon, 14 Dec 2026 08:21:11 -0700
From: Tycho Andersen <tycho@kernel.org>
To: Connor Williamson <connordw@amazon.com>
Cc: Ashish Kalra <ashish.kalra@amd.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, nh-open-source@amazon.com, 
	Herbert Xu <herbert@gondor.apana.org.au>, "Pratik R. Sampat" <prsampat@amd.com>, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: ccp - Add the remaining SNP_PLATFORM_STATUS byte
 03h bits
Message-ID: <ayAJRuN6xlfBuPfv@tycho.pizza>
References: <20261214141659.22177-1-connordw@amazon.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214141659.22177-1-connordw@amazon.com>

On Mon, Dec 14, 2026 at 02:16:57PM +0000, Connor Williamson wrote:
> The SEV-SNP firmware reports three status bits in byte 03h of the
> SNP_PLATFORM_STATUS output, next to IS_RMP_INIT:
> 
>  - ALIAS_CHECK_COMPLETE (bit 1): the firmware has completed memory alias
>    detection since the last reset and found no aliased addresses. This
>    is the mitigation for CVE-2024-21944.
> 
>  - IOMMU_W_SAFE (bit 2): the IOMMU write buffer vulnerability is
>    resolved. This is the mitigation for CVE-2023-20585.
> 
>  - IS_TIO_INIT (bit 3): TIO_INIT has succeeded and SEV-TIO is
>    initialized in the firmware. Cleared by SNP_SHUTDOWN_EX with IOMMU=1.
>    Only reported when the firmware supports SEV-TIO.
> 
> All three are currently part of the reserved field in struct
> sev_user_data_snp_status, so userspace has to decode the raw bits
> itself, e.g. to check whether a host is mitigated.
> 
> The structure layout and size are unchanged.
> 
> See SEV Secure Nested Paging Firmware ABI Specification (#56860),
> revision 1.60, section 8.5, Table 47.
> 
> Signed-off-by: Connor Williamson <connordw@amazon.com>

Reviewed-by: Tycho Andersen (AMD) <tycho@kernel.org>
