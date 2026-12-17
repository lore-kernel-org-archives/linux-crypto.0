Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506810;
	b=RgORBVy/SQBPbV8MXAwkBxLgnot7R9nlY8HMWcSDGocqPWBlTaEI/X4RV4c6JloxGO+J
	 rstBbRyBthQqfmB++Zw343XlR3LM8SrOX5BFoYmo+vn0sWo+XD/q2anu4mus3Eyyypxzv
	 HcWNYNJLbcIlEYyJmpXtrU4unw/E6v8s2OprKnaEZ1KFUkppVOwzPF9pHNIWrHufrV801
	 LmjUO/2gGNp6sLhWRVyPt92m0hcsdwVHM8R74McMvbXSu3Muprz8/y5z296k7PljlBQFG
	 vhTqmewK4LoQinGkWZl4amiGbsDIaorrxX0DfO3sVqAhv6YZuki3rOcU4n/uVIkR1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506810;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lgWDLxb72QDgRG16PW0TqsnFT14Ab9LLuGwRlCumw2I=;
	b=3IfLhDKgqUvGIHQN/dwgJHrUUiMV52gO1QrxlCKMzIESNQ2X4mKYRhLE2otOc+y8S8sf
	 eqxCRoZ1kzhEq8Vggss4uMt2nJj9BcHh6lPVynOEvrgZtPHa8URN140/2wQm3rRGP6oJo
	 Wz/bGfNc+kQlzzB0vQDTfdTKBorrSJJzKFmxn48y++HyWqt1iVOjKXjO3KcBffk7STJF4
	 NXTOA1vkrItSMgEqoUEFZ1DriNAmMuR4YQF0rc6dIZnQ35e+fqPx7GqPuV4CCup0IofFE
	 zaScYELdXh2k38/9ASq8JLSWpiUHzfNNkAbTnbo/0Q1GnWgZMZeHjhnxH/f9kxMZwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ibIMwdEi;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4231606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 11:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4231606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ibIMwdEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=lgWDLxb72QDgRG16PW0TqsnFT14Ab9LLuGwRlCumw2I=; 
	b=ibIMwdEip1gB53eqllWmi7UXlaT1RXA2ZpV4cIbaRtczCXc0UxWMOzXsxrpHYPiRvabPEPP3+ty
	9FRSu65Aweuq2sSNlwm4e1VqzYAmYMYiZD5Yx578vIdETRpbFEPfb/qJlUppAzYPyd303V1YrtC9y
	nLuUDCTNJFTvCuWlab61NKufJ+eJIYkL+evrxpMctdAObNFVBqIhuPdkP0/98NKkm0VGKj1+//wn6
	tHpwXfrwkPpvSAJFRWff8p+QGWOiRQfWUdtq+jKdFKoWGSsFLwzgSonzLquqnPREYvZDZ9hNofgl5
	QJYMVxG7SuiSHMMBG7uIYzVQMQjVwZDdUFEQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe9dF-0000000AJ7o-284p;
	Thu, 17 Dec 2026 19:26:46 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 19:26:45 +0800
Date: Thu, 17 Dec 2026 19:26:45 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Josselin MOUETTE <josselin.mouette@exaion.com>,
	Kim Phillips <kim.phillips@amd.com>
Cc: Tom Lendacky <thomas.lendacky@amd.com>,
	"David S. Miller" <davem@davemloft.net>,
	Mario Limonciello <mario.limonciello@amd.com>,
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH] crypto: ccp - Continue PSP init when the HSTI query fails
Message-ID: <ayPG9bW7nXpgPNwA@gondor.apana.org.au>
References: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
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
In-Reply-To: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Josselin MOUETTE wrote:
> Commit 82f9327f774c ("crypto: ccp - Add support for getting security
> attributes on some older systems") made a HSTI query failure fatal to
> psp_init(). PSP firmware that does not implement the HSTI_QUERY
> platform access command answers it with an error status, so
> psp_init_hsti() returns an error (observed as -EIO from bootloader
> 0.24.14 on a 2nd generation EPYC system).
> 
> On such systems the entire PSP is torn down during probe: psp_master
> stays NULL and SEV is silently lost - kvm_amd reports "SEV disabled"
> and /dev/sev ioctls return ENODEV - even though the SEV device itself
> initialized successfully.
> 
> Log the failure and continue PSP initialization instead.
> 
> The root cause was diagnosed with the help of an AI coding assistant;
> the fix was verified on the affected hardware.
> 
> Fixes: 82f9327f774c ("crypto: ccp - Add support for getting security attributes on some older systems")
> Signed-off-by: Josselin Mouette <josselin.mouette@exaion.com>
> ---
>  drivers/crypto/ccp/psp-dev.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

This does not apply to cryptodev due to

commit e352cd339d428efb51632ff7980f09468e522288
Author: Kim Phillips <kim.phillips@amd.com>
Date:   Mon Nov 16 14:36:22 2026 -0600

    crypto: ccp - unwind PSP sub-devices on partial psp_init() failure

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
