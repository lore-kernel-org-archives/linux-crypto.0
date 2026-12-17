Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509481;
	b=yxEt8glkEL9usN8vctKBbIKhMhJg5gMmk5LnbC7tSXTIOjxs3AsR+hTIgklRz7L+sLxC
	 N9Ls+JPvDD/I1FYjNv0kUtohOQ5hGwCUWtOb6DOmFAqoD82C0zNbKXs+vvG2N6BV9n5nl
	 wOpyOqAn7CGayPWc7/66FCpfPopd7J29tyt4SLEn0D+kYtjqDc+itYeIUKIX/Y55vIwxq
	 2jhD8ziS1PrUfDiYrSLuek3viQB7YnZL0yfkyMNF6zLAutaKEZYt6ujq/6/i6rbmpXsB9
	 kKrDZhlfNY6OI+Hfabw9+1xApv4qPxCog5ZwhbvIRR9s1P0A6tw7wyS+NwoIbZ0MSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509481;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KH9kM4VJTWJfaI3zb5s/i3sXPhDziaVloRszzmuJses=;
	b=AlIfrjAetBPn2Tt2+2gUwNvX6GbVCWeU0weiBmwbwOEBybqtgS4X1ih6r43lOXE05krh
	 SKWaGMqhkJIS546OB7awENxtamjs0Pf7u7S9vZlfP8ThSC/D1WlSiu3Rh7AYyVxbwdR9d
	 ldY/7uxJa3FI2ypMfnvcsVv7uvCXGK3srlujE6e2BX/hHDJC98fty9ul3PfoHrp4Zg0yN
	 5CwAT/zXdmU4TXpViajpkoy6lNLWPz0ghVuSXqVAXXMcl+HjHaQYDTUfM1uY7Adcy7ge4
	 b6w640WGx0Yc+bIft64ikLqRIS6ey7sZC9TL3TSWFdzxN3BTZpzkT+EKUGPx2VXFePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=quAwyLNB;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9C9606A31D;
	Thu, 17 Dec 2026 12:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=quAwyLNB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=KH9kM4VJTWJfaI3zb5s/i3sXPhDziaVloRszzmuJses=; 
	b=quAwyLNBGOjvOPsdKO6FfpJdIrwVZZDsZ/Oo3Iy2VQl0qKold4nfurqBxohg1IgcZR5cDivMDi/
	IzheN3bg3Genm1OA+4m9gbPLun7FsUoH4hONhKaDOV75NCaUHwLZaoB28ZGdX4tBPUPdrs8tCN+jv
	qKtmUsJ0YmonRSEcelJtsOqPXhtV/tMWgLZWVgeNZnqr3F72GjN+haZ7xscfxv0hH2IZExsy/G3Dq
	szv9f9AqI/I7lNmJjgWRTs8OAC5rjFjDsszvBSu5b4RcdBeP8Vh+pArYmj2VSMIyz6xb6Qco+eeIl
	siaLdlDMKHm/F4vnAwbfB8ipoImZ40o4UmSw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAKK-0000000AK0b-45Ji;
	Thu, 17 Dec 2026 20:11:18 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:11:16 +0800
Date: Thu, 17 Dec 2026 20:11:16 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: qce: Preserve negative destination SG errors
Message-ID: <ayPRZJQIeVbwuNyx@gondor.apana.org.au>
References: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>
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
In-Reply-To: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:23:39AM +0800, Wenjia Zhang wrote:
> sg_nents_for_len() returns -EINVAL when the destination scatterlist
> cannot cover req->cryptlen. The skcipher request handler negates this
> negative value and returns +EINVAL to its asynchronous caller instead
> of reporting a failed request.
> 
> Return the negative error unchanged, as the source-list check already
> does. This fixes the internal completion status for a short destination;
> normal selftest vectors do not exercise this error path.
> 
> Prepared with assistance from OpenAI Codex.
> 
> Fixes: 4fa9948ca5bf ("crypto: qce - check return value of sg_nents_for_len")
> Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/
> Cc: stable@vger.kernel.org # v4.5+
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
> ---
> This fixes a pre-existing error path noticed by Sashiko while reviewing
> the QCE skcipher DMA-bound patch. When the destination scatterlist does
> not cover req->cryptlen, sg_nents_for_len() returns -EINVAL. Negating
> that value in the request handler changes the failure into +EINVAL.
> Return the error unchanged, as the source coverage check already does.
> 
> The error was introduced by 4fa9948ca5bf, first released in v4.5. The
> patch includes the corresponding Fixes tag and a stable Cc. It applies
> directly to next-20261208, 9506959bd8b3.
> 
> Testing:
> - Tested on Kaanapali MTP (SM8850 revision 2.0). Probe observed internal
>   completion statuses of -22 with the fix and +22 without it. The public
>   entry returned -22 in both experiments.
> - The standalone patch builds with W=1 on next-20261208 without
>   compiler warnings or errors. Checkpatch --strict passes.
> - The normal full-selftest vectors passed with and without this error
>   path correction, so it is submitted independently of those fixes.
> 
> Review report:
> https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/
> 
> OpenAI Codex assisted with the history check, source/error-path review
> and message preparation. The prompts requested a standalone correction
> of the reviewed errno defect with accurate provenance and testing
> claims. Hardware testing was performed by the submitter.
> ---
>  drivers/crypto/qce/skcipher.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
