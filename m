Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167325;
	b=HAMrARDxTkCpxTv4kgox8PsW45+DDoUv2/nGIYQLXaVipvJqRBMoYr3ulIwYXQ0ZhAF3
	 CyxfbFalUwUw0/Ke+I5yTfGfGBbHHZa+Z9EMwE3uvTG+diDPieU0O5tkBnwTM8AflrxJC
	 uXzJV0GYnhncqZ5fWOL4/Lwk6uwBO72kNe5LeSLaWIrALMDOzylJh+5sBBRs7bXXjfPRL
	 TA5JlrMaTsSIKV4yFAj5/IcTJm29dobbgpWoA+Tl5hG4aQROg1MpzpfbvFrJJzEd5NIHU
	 3sgCKNyVGIO4EDQdfuRXiJHA/ha46pub1bexWIum/UO479ffzXdZ8N+MKCgsgF9kQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167325;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1k69aqMop7ckBKn5HIdJXm/XmfhUqTB7Q1Rzef6nHFc=;
	b=X5qVZeWSWMdvZKAgnujimSM+7pL2plXS+oS/7ZjzBa0WGL5KR8f8mDan83DTkOjH7Ii2
	 dXKs2Yv35Ev8O53m4s0KOS5KCERWCVIgrwCRKRNLCvjhHMIjNCBh8/3iQqe4Vn/geS48O
	 mRa3OVLUO8InsMm5ah1TRCodqZgWX9ufq8HaqRoZ96yXquB1LTYkIdC6T6rLPni0F1q5x
	 HTqTdjMHhGjxuhIafoTG8EqaGeM4rdkY6Dx9xkRXUUo2ocoDaCExOq14qcuKn2PsuiKAh
	 Lo/QieXbdYqe5synO2zGQ5mf9HiOUeXKYA9MbOtlbD0ryo/3+jnzNeTzLobXosgFbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KzpNwJAH;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7B8606AFE9
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 23:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7B8606AFE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KzpNwJAH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=1k69aqMop7ckBKn5HIdJXm/XmfhUqTB7Q1Rzef6nHFc=; 
	b=KzpNwJAHwu2SzRqmdDGl++1Hn0lHSuNbVzjdtSx1a5eD/0D0opzh5ezZaD9iuX1w9VAp+wGdSP4
	n8vDGSh1PlCXMpCt4YH+btD2xeG4D6pGwEzAUh/M/4Gi8jbOEA8UJJB8jFO7Gvrw86dKdUbeSijAl
	9Y72e4oGZAdBsI9Ge0HkFpywbgzfGEc2cJ2gpdgpdp4HRI7hUy542cCtn8nsFfOALMYLrfpQlxYfR
	MCQgM3ROLffejCC99IYIjUSsRJkPsOnsEulACD4VVjayyn5kKPPEn4S5+fruUhDAu/6o8XM+AM7tD
	tuuKWKPorgGTSS/Hn4edGXzY5cJNo5+VJmCQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYXAf-00000004Asc-2lTH;
	Wed, 02 Dec 2026 07:22:02 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 02 Dec 2026 07:22:01 +0800
Date: Wed, 2 Dec 2026 07:22:01 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Linux Crypto Mailing List <linux-crypto@vger.kernel.org>,
	Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>
Subject: Re: [REPOST PATCH] rhashtable: fix vmalloc() deadlock in atomic
 rehash
Message-ID: <aw9WmRRJ22fr5iUQ@gondor.apana.org.au>
References: <aw6MoRjvCFaY4kc2@gondor.apana.org.au>
 <7eor57dtxnuj7gb23aj26wc4igckzww76cjxjc3ltp7evt56je@n7ytnpknwjgv>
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
In-Reply-To: <7eor57dtxnuj7gb23aj26wc4igckzww76cjxjc3ltp7evt56je@n7ytnpknwjgv>

On Tue, Dec 01, 2026 at 11:04:45AM -0500, Liam R. Howlett (Google) wrote:
> 
> +Cc David
> 
> I think David is tracking this fix so I'm adding him to the Cc list.
> 
> Thanks Herbert for resending this patch to the crypto list.  I guess it
> will go through the crypto branch?

It looks like Linus has just applied my other patch:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=693c2e04e3f1d4c59af236e1211b7b8cb165a790

Which means that this bug should no longer exist.

But please do double-check this and let me know if there are any
remaining issues.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
