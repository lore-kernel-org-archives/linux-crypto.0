Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504340;
	b=yewe+nSSLymrrgWCcyL2aLA8l7lkSybxa+9JRnxcpRqBRFJ32MD1Y0kuWH0quf7ku3HN
	 lgdQYaKe+B97tijHJStQjip80XA30PLSa7GSwfLrG4mR2Os0F8eS28/73P+xe7EiGGRYD
	 0+VodA666cw7CcFSViDss7tXXXifVE9lWNQSqRql4MctZe+hWNcNCYb8DsxJTBzoQhXDP
	 RgwjuX9wEr7nWXkf+QAG+teElIDacUigcH/NTI2DTgXcQNbZcXqRgvtJNAY+7FCCzdaYw
	 1vLj3UcsRWQODyQlQprItItXDMep3OsgcYKn8tarrsghZcaQcJtReZJSnAn5nXpO4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504340;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=k+d2RQvqxxfTaCYVRsIlyF/mp7MEaW/1hdXKNEZLZc8=;
	b=VWxRwOHlKLFyLJh+G4lMLAUCaMccgm2O4QZ3JagfSN37S7mzJybGWyDAcfhnm4dTOnN8
	 0sBgGm7q/oSvOhUlLBvipV6HV1mufAdHzoXg/X9e1j942WRlMy9rwlvPQGfwKf/+GN1HB
	 +Jg60ZR2MGQhudpW3o53zagK0/mKLCpGigbZMezURVfreokw0N7IGa25ipJNjzBMovCDY
	 44RDDCo4gQG4umXUubWhRsiweS1xyIdaK1QDSvOPYJOu3F4UkPxLghtf3cKBObDx96rXX
	 CevLkH6+GLZYkJZr9H6mQm+B5uZ5tPS3ezDxd1C4CVgr+VHF/n1k5kU5EumfXP1ytzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=hX2X0nsz;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BAA606A31D;
	Thu, 17 Dec 2026 10:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=hX2X0nsz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=k+d2RQvqxxfTaCYVRsIlyF/mp7MEaW/1hdXKNEZLZc8=; b=hX2X0nszIGDN5b+wbw/jgUqid4
	yWM1MgpGDCK0lz/qQYgvPC97HNa2PfkHk0+9BIaTWxCvUT1PVxGagfXtbKfYC3Zu9UB50vLkxm3Rl
	y2n6Zi32TTy8QKqMN16A9gk1pHCPS9i0i5OhJxyd/wcwi4aLP0HTbTxUIcbULH3zm28TPB6RNFmgC
	tyy5hXKo32Q8cnZvFY02WUbrsHgQinMZNgZRgr5qflMipJSB2+uCieAiAqs+jmxjuHAAX52iSQe2Y
	Hsw4xq4h82x2scM/3HrTWgfEDqbQ+V+WH6OM422LEt/O5MVDyxo99F7FDDqdZvpILTgZtUzZqaL0j
	cqncXSMQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe8zP-0000000AI3J-1qsu;
	Thu, 17 Dec 2026 18:45:36 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 18:45:35 +0800
Date: Thu, 17 Dec 2026 18:45:35 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Junlin Li <junlin_0118@163.com>
Cc: schalla@marvell.com, bbhushan2@marvell.com, davem@davemloft.net,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: marvell/octeontx - check array bounds before
 writing in ucode_load_store()
Message-ID: <ayO9T3ByVhM4FGp0@gondor.apana.org.au>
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
In-Reply-To: <20261212105427.82898-1-junlin_0118@163.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel

Junlin Li <junlin_0118@163.com> wrote:
>
> @@ -1390,14 +1392,6 @@ static ssize_t ucode_load_store(struct device *dev,
>                if (!(grp_idx && ucode_idx))
>                        goto err_print;
> 
> -               if (ucode_idx > 1 && grp_idx < 2)
> -                       goto err_print;
> -
> -               if (grp_idx > OTX_CPT_MAX_ETYPES_PER_GRP) {
> -                       err_msg = "Error max 2 engine types can be attached";
> -                       goto err_print;

Please preserve this error message when grp_idx overflows.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
