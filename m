Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807510;
	b=SYbj2i1iD1lJd1xJlPk/+pZ/Q6iOVGgwwZpzWikROZIN9HHDxr2Z25S2Kdx7ZDlX28qU
	 8MNEG9eTL2qVxzdo98Bcquiy/ASggNjfZdaYxc1ytr4IsK0HqDLuJAfId7Vy+KKadwj8r
	 urv0dr/PviS1fUFYruK+W6jH8u5fYRODEDmP/8o1ijZ6WAfizMAdJcg5k/pmpzpSxAToF
	 ELwIItNbeEic9IWabcAtgWudUxk1Lmonenho41b0kfHdYfLsCoGIuNx2GQhPVrqRkyZBl
	 Z7CXtCIYqBNqfzN1S0JKSgNPEMpjjzwhoOuloiZj9Si4o0IUXwQL4J1ot3l5ZaBhq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807510;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=e17JG96whlvOVOz8RryNUlWPP6i5KuAkp/YIRdw987Y=;
	b=FkJfAeXM4MhZHs8IAKSOxDxWMlzNoITOJA8cyFyHLf1lQn0kLMKpunwrXVapKO17fzlt
	 Rsh1xaseI5+HbbDppL+Ik9xbyApqZ2KO7sCGgg+nGfEMkV/7oy8U9lwxacYs/K6Y/iShX
	 5oC3dNY8Bo4V+DZ2YfHOdunqGRYVOW9dGtpa44Vjzvi82f/tfyjUo5eSWSQNJ87biKlBZ
	 dXC5USMEsdQ5atwFFFpTiXIM2n3dkDz1dvBWJDEeor2JN9Go8fh9qJXqm4sHPif1N3Etd
	 VorbXp1cWjKUAtd/WhkWQne5RtZ7Carj4ko83o5OC8u4aV8yuhRmZrmK0qPoU+SVsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=tJ6ZJfZR;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0768606A330;
	Wed,  9 Dec 2026 09:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0768606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=tJ6ZJfZR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=e17JG96whlvOVOz8RryNUlWPP6i5KuAkp/YIRdw987Y=; 
	b=tJ6ZJfZR72KZp5g9eYhyES0mCQqRbXn1F9YmtN185tbZF3N7cHjHD8b4ipgEQExf2VDNhZjW4g9
	rxNwD3e684vL0GCNQvgW9MV6iQDQStT56LCmt382s3G0BH36cR75r26bEyXbrPUtGbp/zxJ0A0g9/
	Uyz6R1UevwAYUIrMA2LKyYpJUY6xcPoroSibu+7gurTZOBY8VrH8aTFHEMg2CVqQwgHp3ltEhNgUw
	jfJTqRsUNCsP0DNyovQTa8/9LYQet3l4DNZykfZKh25uXqs83y0RWFDPtmd8t3xWc+c0iixgqEJfJ
	OcBAtMjix5CIfdQHP9OBkwAeUKZTdEIoKdaw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.3 #2 (Debian))
	id 1xbDiA-000000077Pz-43ao;
	Wed, 09 Dec 2026 17:11:44 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 09 Dec 2026 17:11:42 +0800
Date: Wed, 9 Dec 2026 17:11:42 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: mt4022@columbia.edu, Daniel Borkmann <daniel@iogearbox.net>,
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
	linux-kselftest@vger.kernel.org, tz2294@columbia.edu
Subject: Re: [PATCH bpf v2 1/4] rhashtable: Add trylock_irqsoff for callers
 that can't spin
Message-ID: <axkbTlfeEvEcBvmD@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-1-207aedcc2215@columbia.edu>
 <axJF-QDb1VlRdOLl@gondor.apana.org.au>
 <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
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
In-Reply-To: <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>

On Sat, Dec 05, 2026 at 04:23:10AM +0000, Alexei Starovoitov wrote:
> 
> It's not only NMI. rht_lock_nested() calls lock_acquire_exclusive()
> with the bit set. With lockdep a prog on the lock_acquire tracepoint
> runs there and in_nmi() is false.
> How about "reentrant" ?

Yes but the other case is essentially an emulated NMI so I think
the name nmi makes sense.

> BPF_MAP_TYPE_RHASH is uapi since 7.2.
> Are you suggesting to copy paste the whole rhashtable logic
> into kernel/bpf/ ?
> We can, but that's silly. no?
> 
> Can you live with the flag under a better name?

I will take this provided all the technical issues are sorted out.

Cheers,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
