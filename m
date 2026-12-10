Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892650;
	b=ukXDrWKlU+7wyKIKy5wwbEUcWHjptTNzcdpyLjvWA7owtOAo8AmitN2j0hIg2bKxIHFq
	 /o1mmE8Jto+xXwOdSpJfIxeipkvw/0pnZeDLfW7/L9TfuJ79SSULsfdjtytQo1BCH23xQ
	 lAqt3TVuPF61lNdzyBDqxi+olUYJU8TE+z1XvtBgZZEkJWbgT19J+p2n77XHQjo/ErBLD
	 vGphs0+chpl9CAxHMcWlK1PlNywwt+gQN6qxUfOSJApFFkKY2nd2MawLnDfJIN+6TpQh1
	 R6DXhh/3QprMdTXXgQZ7OZAUI/BhsNyZ7QxfMwD/CkmFMy0P0L8ZCV4W+4XwA9F0s8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892650;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+ywPliklJW+kZGUkm14vBZbkuW3783vbZYmXpBwWl4M=;
	b=cofoKXP4lS0LV5f58MSyuK3il+ncUPv2Xseby0WVrG0iQzCnxv1KePSCKQDkqbOeYPvx
	 7IM7mmKv+5g4V3obAMVaEPNkE5GPvC6doqdPZ+ORkqAtiGim5oBHzBkOsYJccGebTJyZ5
	 bhDbfooP7mpG60+oV+0OwE9sVlTVWVVv85p6jVzjjoLcFdTlRMbM+PXD5+iv2dK0LREV+
	 IjffPGOm9sgen48dXINQF9YcBoxydaechn9hOro1kBGG051QVZ7M85aZZ2o91nz0UVcs6
	 a1xn2bYHGM6QNWCbafK+qmqTz3z6ZGfk3wHqZ8Z74jz3SBrHwGMSwsu70qyFQ78M0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=iD2Acz9k;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA35C606A325;
	Thu, 10 Dec 2026 08:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA35C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=iD2Acz9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=+ywPliklJW+kZGUkm14vBZbkuW3783vbZYmXpBwWl4M=; 
	b=iD2Acz9kWMTF3whgHr6eDt3tvKsx5B7OK3SbgdeAsYmkaW0QBK7q2Gw32m4yKSiCrZe6Df1dKUN
	OYoO4f2QaFPO1urL2nTZnaZDPZHi/Stuzz24FvGTOpb9aHhgo9qxorlT0WW6LqukFzoBlEg8yLLaR
	UxKYg59M39NJa76vyzzXOKBYTtdrpXov357m7ZzNW3IYHj00w2fZkXmuWP71Yk2qKq4KJrSnpOzzO
	HFi604QzWWMP2I3WbYKnEKFjaw/CNsxSMc1rcaS63UQkVDk1KTF8ECYkJrmp8wgRI1Ter24da58by
	IIHKLC6TRN5U/ChvsWl5lI8j6TR2uRex1P2w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbZrA-00000007WuX-0HCy;
	Thu, 10 Dec 2026 16:50:29 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 10 Dec 2026 16:50:28 +0800
Date: Thu, 10 Dec 2026 16:50:28 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Ashish Kalra <Ashish.Kalra@amd.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"David S . Miller" <davem@davemloft.net>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>,
	linux-coco@lists.linux.dev, iommu@lists.linux.dev,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] crypto/ccp: Complete SNP shutdown cleanup if IOMMU
 reclaim fails
Message-ID: <axpn1Mz5h9Jzn24g@gondor.apana.org.au>
References: <cover.1796672218.git.ashish.kalra@amd.com>
 <a36b36be7c5a26cf681d68a7b03e8e56be7af508.1796672218.git.ashish.kalra@amd.com>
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
In-Reply-To: <a36b36be7c5a26cf681d68a7b03e8e56be7af508.1796672218.git.ashish.kalra@amd.com>

On Mon, Dec 07, 2026 at 07:52:48PM +0000, Ashish Kalra wrote:
> From: Ashish Kalra <ashish.kalra@amd.com>
> 
> When amd_iommu_snp_disable() fails after a successful SNP_SHUTDOWN_EX,
> __sev_snp_shutdown_locked() returns early, leaving sev->snp_initialized
> set and the SNP panic notifier registered.
> 
> Every later shutdown attempt then re-issues SNP_SHUTDOWN_EX and fails
> again in the IOMMU step, and once the ccp module is unloaded, the panic
> notifier list points into freed memory.
> 
> The firmware is already shut down at this point, so report the IOMMU
> failure but still complete the shutdown cleanup.
> 
> Fixes: f366a8dac1b8 ("iommu/amd: Clean up RMP entries for IOMMU pages during SNP shutdown")
> Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
> Reviewed-by: Vasant Hegde <vasant.hegde@amd.com>
> Cc: stable@vger.kernel.org
> ---
>  drivers/crypto/ccp/sev-dev.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

Acked-by: Herbert Xu <herbert@gondor.apana.org.au>

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
