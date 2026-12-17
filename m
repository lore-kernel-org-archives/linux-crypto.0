Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503984;
	b=U4oOTVB1LzC+e9SDGP1WDP9oxiuEnQcOX0qPJTtTvCSGUcAQElKb6QgJ9eQtSh4PSNQz
	 EPFNGYrlsvGDZTQLY0uhGAHQ+FrgNdw4ifZOUQI9jH3c3JvKmuOJaE+WUjPwExWICBKji
	 LZC0s45W3xWVmrexM1SMYqXGkG8cnmIygiM8vREdx53bc11IksZqthrQKUJqkeT1n3aXw
	 1RhR3ORBfR7AaWppArhZEv+hfRV1XvMD98X/YWohImzE6BiDfHJLkIka6WUsGwyGxomlP
	 ozyuGknSS61KTFWw9USHHQZJnFeFz11buWFiiElD4cwM/s6Yk6geTHFSOWOQ9ppPyqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=O/NZTyl3dnp5gINl2Wc8YAAityr9x7xbv+5vbmSDPYI=;
	b=VP+uEgDCop6RxH3vRFa8a+prBYXaFJrGVkGjc/I3Juh/zA0i7s+kS293Y+p/Q4cvmS/N
	 bYZSZtU3P8T6htDdj2IuO5BAjRKIkjndsKxpzaM/cjkRPcCw0f8AdZ0aOsnWqcEfXkEul
	 5y/bo/3LHq2TOrODAf+7/jCUrnRBBwYsOiPFEN49GoaiYpUyDqbbbMKlx+NKTXhsVtDl0
	 gYzuFrIgp+50paXrwzFc17SwNz6uX6x5TDiBz45YL4p/3irOXSmnHzmch0ndbWWEmpQh0
	 L+zmWnvUHta25hXOssRw44UsPwzgfh30lFw+/XldQv2xflQOAr5yhf3I34i/aROJNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=YK+PI0XS;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C939B606A329;
	Thu, 17 Dec 2026 10:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C939B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=YK+PI0XS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=O/NZTyl3dnp5gINl2Wc8YAAityr9x7xbv+5vbmSDPYI=; b=YK+PI0XSzjn+JDYd+tdWmUvFPQ
	ph4sptlk9Pk8Go11jy+XSMg52zwwyKs4wFZkAa8z9eADb/Dx92Pqq0jndZMn+htOjkeUCIlYyWfWD
	WF4GJQpJJbKSAE6/h8QtP9SnfFmx6t1Yv6xhCOQ8YAVHvBoe5WMU/el5ZD7Ua+oz77mUX/I6iVxFu
	05umkxpVRrBghKIXDHpKFy6PBAa5TvqsVp6BJpzyrfix5zahuYhVEqNp9MUCOWSVFydLoWnNxS8UM
	yEnO6P7lJpnAJg35Ey+AvS+RfGZ6bq4C7gzHll/prc49zv+ROaUWKR/1KSQTxZt74cTRbFz3m640J
	NrxC6wUw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe8tX-0000000AHr1-0o3M;
	Thu, 17 Dec 2026 18:39:32 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 18:39:31 +0800
Date: Thu, 17 Dec 2026 18:39:31 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: schalla@marvell.com, bbhushan2@marvell.com, davem@davemloft.net,
	yuanfuxie@stu.pku.edu.cn, haojiang@stu.pku.edu.cn,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: octeontx2: disable AF-PF mbox IRQ before destroy
Message-ID: <ayO74_8pq_LqHIse@gondor.apana.org.au>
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
In-Reply-To: <20261212093024.2753956-1-haojiang@stu.pku.edu.cn>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel

Hao Jiang <haojiang@stu.pku.edu.cn> wrote:
>
> @@ -851,6 +852,9 @@ static void otx2_cptpf_remove(struct pci_dev *pdev)
>        otx2_cpt_cleanup_eng_grps(pdev, &cptpf->eng_grps);
>        /* Disable AF-PF mailbox interrupt */
>        cptpf_disable_afpf_mbox_intr(cptpf);
> +       irq = pci_irq_vector(pdev, RVU_PF_INT_VEC_AFPF_MBOX);
> +       if (irq > 0)
> +               disable_irq(irq);

This should go into cptpf_disable_afpf_mbox_intr.

Also since this driver is doing everything by hand anyway, please
get rid of the devm for this IRQ handler so it's more obvious what's
going on.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
