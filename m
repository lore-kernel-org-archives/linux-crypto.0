Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806134;
	b=C4WA8mWYSKIIdmR5RwEBch9jnmZaqxgwhwtOkUMHtWhphtIzLvELhOOMcgrGpJPbsUsg
	 bJA1UaTrwsdhQKCll6aIz65OzaTmg+b0/90qeQUwrSCHPiT778Du/bvYVi24w82r7lgm1
	 cnE9ip4J87nmGRsfdNxXD+T7pNGifI4fWK8uyd0EM0j5n2v8//MQzErYAsORwyBiDdiQN
	 wKuFeQYeiazvB3AJiTloZRHyqFT54l0+HBx7qxXxHcfSeGYmQbv55QYsbD4mpjsS3LtgV
	 L73J2fBphd2JPJ6dLTINipYNNZj+xRqNBi0BK0k8UcwWokren8qZkAEBcBo1m1ruULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806134;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bVFGUGd3jYoRp8BzbJ1EUT+oA/dwGBKYmfB+Vh9uN/w=;
	b=z/qYOMb9wQG9arHf2dkkKr6aWajyuSMSa3cNJ7Nav0cEptGXfIhwXxyiVpiM8kTQgDER
	 xdnfgQUoyZ72F4P7p9QEFAq6UEk28e1px8s4DqUzIEnkGnLKWcPSXALmYH3Ms1fCrGpgv
	 8fckZ41i1D9TNa/EkTFDBuBrAcKu4KCeZcwnwNO2RBUS3OIRcvLFM3pt0Al5y03W3wBqm
	 5Ho9yi1YNHoQBYPOOEzmV5mZaiikmUlpLcwgMvhE4Cd0Hy0fxsoPdrRmvOd0ZZiFMsTcm
	 2EGqY1nsNF1ANBu5/FQ0rifTJKxKJnr8aGzSd/gDOEe+/uyJDBZcgeIGY7f23LJjkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KPTIllwP;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAFF606A31D;
	Wed,  9 Dec 2026 08:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KPTIllwP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=bVFGUGd3jYoRp8BzbJ1EUT+oA/dwGBKYmfB+Vh9uN/w=; 
	b=KPTIllwPd3kOzqXH6wSJjQvyMg4gPtp+4id8JKRdeO+JC+kN+bBcdHwlMl0WMAXlZEPMCtefB30
	V+usP9wQPEMhB2opmmgiA7ymIrf8ZtiwHo+wSFa7/qxG7R0df/5J9I1XpSzUGclqDdX/4W9Srgait
	BzhpoFc3RpgSAmTo9vzPmkHt0rF/4yf4ZWD+g8onim6t37Q8+Uv3gYVBOn4ThlrhZw/BQIRdohpsA
	3eRK0kpZj1r1ISmcC9BVEEHdJP8+2G7oVYPW6tgzQLur0DFiiluTwR+/OTLQMNe7r1X9C8W8+csEp
	Q1G8HSloq3dpx5D1MWHKF80Tvb1oSrN7P0uA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.3 #2 (Debian))
	id 1xbDLu-000000076uS-2FJc;
	Wed, 09 Dec 2026 16:48:43 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 09 Dec 2026 16:48:42 +0800
Date: Wed, 9 Dec 2026 16:48:42 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: mt4022@columbia.edu
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, Thomas Graf <tgraf@suug.ch>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, tz2294@columbia.edu,
	NeilBrown <neilb@ownmail.net>
Subject: Re: [PATCH bpf v2 2/4] rhashtable: Don't retry trylock_irqsoff
 lookups with IRQs disabled
Message-ID: <axkV6qJx9qOk0hj9@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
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
In-Reply-To: <axjtnx02H2-ZAZ_6@gondor.apana.org.au>

On Wed, Dec 09, 2026 at 01:56:47PM +0800, Herbert Xu wrote:
>
> The change to RCU_INIT_POINTER on the other hand looks like a bug
> fix to the commit 46c749eac979c0bf280f760971367e9babe4d05f.  Perhaps
> it should be split out into a separate patch.

Actually, I don't think there was a bug here before your patch,
since we always rehash entries from the end of the bucket list
first, working backwards.  So it was the *pprev assignment that
required the write barrier, not the assignment of entry->next.

Whether your patch really needs this or not, I'm not sure yet.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
