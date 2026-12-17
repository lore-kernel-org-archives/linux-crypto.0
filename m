Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509993;
	b=sQnQJZHB4BhvoooEkeA6xu+1PAv8wKF9LITS9GLr9flqdP7H7TTa2B89xzu0hYxeeZ0p
	 ByMo5a0iJ9JGDgpCbB7JU801+IIf+PdDmW4Pp1xrmLyfxTARwJ9gQn2+NuMQ03CPQXOvs
	 fMhw57oz6ol57rKu24e8eJkNrD3tBn6nRAd2YchR/Ht0rbqKL6fEpWVQu8oFd06gENK6H
	 SD9yp6d6R42/oUfmqdPKXrUDNpVWJq3pxqI7KCjIoLAhVo456A2Fx0wk9cc1lOw2Nd8Nr
	 7TeZyjvJadmOw4atAE1RdFHtC93PrnXBfdYcJ6RYRpj7fFEQLy9QrfXKdx2ersva43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509993;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GyxEzIbxEeAt2jzqcI/b15aOzPX2eiaDdkwbxQnvDwU=;
	b=r83BNOzJ3yzIG5RWv/mLIzJF4WcKzrZqNDkL2/d9ieAOOJ7hBLjYLbVR6TH0TYi7CBQe
	 zmvYsVadTiD2nxcexmUV0tg8OCkzyptuV6CZh6bqtslLd2aAXl1fJYF3xkyDJAFn8HKRc
	 kMyJ1MaW+QBlhPBZsXWIOGFkKpgRqk3B3F2nTUMxlIwz7TCs4z8iUisFVcGvybuNmz8xK
	 lwD5ZxBJ6zfI3HJQn6U+jITv1hnfs3EHCSy9fbs7X7G4ZMPbdImCPdz2EbxzP+mtNZnQW
	 y1wy2vtlV60Z8Cs5JBG0fibNF3NY9EGVe77SeUBM7XEJ9kEL/88IgvDtar2B9nKREzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XwFVWKYC;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759CF606A32C;
	Thu, 17 Dec 2026 12:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XwFVWKYC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=GyxEzIbxEeAt2jzqcI/b15aOzPX2eiaDdkwbxQnvDwU=; 
	b=XwFVWKYCdsfStqWnS21nueGte9SZAE5/sW0X9iZF1oEHvfC2I7MEsCRzPuDL2qhP2+V07fT+QyC
	C19ywduWUm/Sjg3ZyOojw11OU1jTK5YuhcbrAIYDzsTmcrFx8+u34UyI3LlXgXhCNlPWDPvy/BAAG
	VERDpTMBLZH9qkMgGfUSN8orAnO8uShv1n6st0ecxQk4xUgSr7YF+sbJqf2J5nZnPIYtyyP+K9k4w
	tKkdASEvziZ016dn120yjbKlgdseDfQ7pzcu5Mv8ll3Z9k04BhMUJCEXaofowOoFw+SUbyE+ZshtK
	N6Voft4RAHMjvo3oD89oRIBqCJdVzdiF7M+Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeASZ-0000000AKB9-0zoS;
	Thu, 17 Dec 2026 20:19:48 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:19:47 +0800
Date: Thu, 17 Dec 2026 20:19:47 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Zhiqi Song <songzhiqi1@huawei.com>,
	Longfang Liu <liulongfang@huawei.com>,
	"David S . Miller" <davem@davemloft.net>, qat-linux@intel.com,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/3] crypto: share and use the DH public key range
 check
Message-ID: <ayPTYzL8X1wb5p66@gondor.apana.org.au>
References: <20261211202957.1456924-1-rc4d5a@protonmail.com>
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
In-Reply-To: <20261211202957.1456924-1-rc4d5a@protonmail.com>

On Fri, Dec 11, 2026 at 08:30:24PM +0000, Ryan Prinz wrote:
> This regroups three previously-independent patches into one series,
> per Herbert's request on the QAT thread so Sashiko (and everyone
> else) can review them together: patches 2 and 3 both depend on the
> helper patch 1 adds.
> 
> 1/3 adds a shared SP800-56A rev3 5.6.2.3.2 range check,
>     crypto_dh_pubkey_in_range(), in crypto/dh_helper.c, instead of
>     QAT and HPRE each carrying a byte-for-byte identical private
>     copy.
> 
> 2/3 is the QAT missing-DH-validation fix (previously posted alone as
>     v1-v3), now calling the shared helper from 1/3 instead of its own
>     copy of the comparison.
> 
> 3/3 is the HPRE missing-DH/ECDH-validation fix (previously posted
>     alone as v1-v4), with its DH half now calling the shared helper
>     from 1/3 the same way; the ECDH half (ecc_is_pubkey_valid_partial())
>     is unchanged.
> 
> v8: resending with no changes, to match version numbers with patch
> 3/3's commit wording change, in order for Sashiko to review.
> 
> v7: each patch's own notes list what changed.
> 
> v6: each patch's own notes list what changed, all found by Sashiko's
> automated review.
> 
> v5: resent with a consistent version number across all three patches,
> per Giovanni's request.
> 
> Ryan Prinz (3):
>   crypto: dh - add shared DH public key range check
>   crypto: qat - fix missing DH public key validation
>   crypto: hisilicon/hpre - fix missing DH/ECDH public key validation
> 
>  crypto/dh_helper.c                                  | 62 ++++++++++++
>  drivers/crypto/hisilicon/hpre/hpre_crypto.c         | 110 +++++++++++++++++++
>  drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 8 ++
>  include/crypto/dh.h                                 | 15 +++
>  4 files changed, 195 insertions(+)

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
