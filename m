Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393935;
	b=5GdH/4JLcu/MkuelljP3GKfo8aTdkcgkw2IYqFV2BItj+22CSC4/eHpeBeBF+V6FoPel
	 A+3cR7t7tU1cJrhMhBLXMqKtxGe5nhaUPo0Yk9Bbh0gh2InErH8vYq0SDZq8Qmp+d5WZV
	 7E2hQX/9a56V5AmGbUKH/kHXuH9mJR5GPoEsr6jRPA9++5tN19e8b4Z6aa0wsr6UgAg47
	 l7N6svkvvntSsE68mEY00Jlx9lfaTAk96qhkstYgc3zAWf7DOriXmBWMnhm1ZvY1L+ypo
	 mZiTJzKVs3cPW5HngCOYKaZHOGbjhv1dSuVYgiY4wii1Wpunlh7utl0ebmpkbKFlVCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393935;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nEdkOmVfjlT73EsLKseYGoogvHe3Ajd/nOUgwB6wKV4=;
	b=Xrh0PBQJM9Vs+Ouk7FvCjsuKtgMCGT8BZ3V5foU3nndRFKZ4dJdSxv/TQdFeOZXyo5RX
	 SiTc5LNlZgN3S9tt59ClxKw/NFIZajY2waCifO78/cSJrGY0Dfoi+XUx86foFoGLE/6tD
	 bFoXtgxdghvwky679vQTqr080uyBffA6wlKbn374FlvPv9J9tEGGO4aSN2pQi7D0Auvax
	 8O7Lj3Mx6PXRkUC1HjyNxpdy2zrqU9+T5fVO7eYUWIOKUa6DgnaFfEj1m7RPb3c55tvxn
	 jOnLz5wABCjdUxnGqQy7CmyHWckpCwIDUlvKuvK7wGNt2D1O46BbPq6c8AcekAxFHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=J2Zps9Kt;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03AB606A695
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 04:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03AB606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=J2Zps9Kt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=nEdkOmVfjlT73EsLKseYGoogvHe3Ajd/nOUgwB6wKV4=; 
	b=J2Zps9Kt/xeoJKWgdirUKUuDiGGcz5yJCs56u7WrJqnozb/6x7u8D4h1fq6N5wF/yxxMJwoSmDD
	w+Ji2jRp7wQ4koUpsEvK18SlkyIY77UgLS0iorAg1AMevnkct00kuvVL7B3Xm2C2hYy8TUXtqENaw
	XOBI6oKr5MEAyzYPTAyye2nKrFb3iXMwo8i1UKIsBJBv8rqbF0l7p6JcHU806allwR+UWklA+32DY
	g0e3oR5AnU+ggHsT3mfHE2BJg8JQSs46PJ5Hcs35i7IxuoqN9/oWWioM2Igv/CgyUqMv71ihufLQY
	v90OEUHobb/ObQa9uiUvqUv1L1uiprX6vGUg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdgGa-00000009jUF-2DYO;
	Wed, 16 Dec 2026 12:05:25 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 16 Dec 2026 12:05:24 +0800
Date: Wed, 16 Dec 2026 12:05:24 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: NeilBrown <neil@brown.name>, mt4022@columbia.edu,
	Alexei Starovoitov <ast@kernel.org>,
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
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-crypto@vger.kernel.org, tz2294@columbia.edu,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [v3 PATCH] rhashtable: Rip out unused null markers
Message-ID: <ayIOBJgh5OOBA-eS@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>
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
In-Reply-To: <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>

On Tue, Dec 15, 2026 at 09:46:07AM -0800, Paul E. McKenney wrote:
>
> Easy enough to do!  Naming is rcu_assign_pointer_unconditional_release()
> might not be considered a friendly act.  Thoughts on a good name?

Sorry I'm terrible at names :)

> Left to myself, I would use rcu_assign_pointer_release().

Sounds good enough to me!

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
