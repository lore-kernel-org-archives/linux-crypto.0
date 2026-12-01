Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115524;
	b=RhYBGBiXPBA3C+zSQCBepEGb68MrE02Y0/lW6Dbjd4HYuBVHFlDWh88lCcV+ZWIekTIv
	 B6LjEN+dGcGb9FQBmT//yMnqB9hAkc1v4wEqNwTkEWd1NR9C3Rq1CEesElp1KQQhajmdc
	 Qk8W330vBOfIpE0+7mvStDD7Wx71KhhSxJB2oQbizKzxU9/kh/fcdjj1If5pwWjvUgJX9
	 DJ3qrCzWt1rKak+WG6uZtV+25q3jLjCSCylcsyQLpLNeomx53AardMY78h1txdeZrcY6m
	 xrZwAX38zsmQ0nqa6W4VVDvwQEne3WidZG5XXTFv55EvAGPhaxXwN+pSUdcxlbWMnCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115524;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CPGHux2IJrOQfc7qjQFqiCR6vXVwOtmP9UkQmGolmBE=;
	b=FDlDSWXsRmPwtIeQJ6R/F40p973lzePbPfpMuHxA65q+aV/et6nxMK07TFfaT44moOnW
	 X3CAf4HALueHc3jZM2oPppI7s9F1ckBNgFx8FeMGqIrz+w+O03fmRVM9kIBYoOAkwDhWx
	 uIYoogvN2PcXWs2NuienAqXGLHIApDqC9nI6DBiKupFwe2rkLUUhXqO/x/urNg9RKgJJm
	 quZ53/1C7aYc3sicZ2nSJkhxBlA7LDTi6oIrD9/2XVRdH+XSBVSzVkPtsmQUKLF9uNnqv
	 pCPt2+eCjHUQc6lOjudWU28qnhwmxbpSMlcrus1paXKaeyDavMjxZje99OdDCCjFPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=luvPdapW;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8511F606A329;
	Tue,  1 Dec 2026 08:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8511F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=luvPdapW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=CPGHux2IJrOQfc7qjQFqiCR6vXVwOtmP9UkQmGolmBE=; 
	b=luvPdapWHJ8JMd33XFsVK7y62CxUuT3wAzbwzy3uXsC0+KqDNz8rS3pLkttbOwu35lN695+bnam
	SzeU/hSF2E1DMTjcnAtQhvNzrdMvTYq19HVKvXMNOtDY7S0rd4wEqQ+HZjhP/vfT+dNLUu2PXskdS
	Rc2Gxqfvqauzl/oNu0zZfNy/XjtNimpFGDXqw8Fssw0DoFCMeu84ppqQe3ASc8yY5vRZ4xAS/bkh6
	O/Xg280Fi38jN8OFygq5YeltZOFtvlAcd7nOqGvlXSE3mtL/ty7ljW5vi+G8gpTIVJyU4NfGRUW7O
	cc/yu9CwcKiU2SjwBOS/+ywnqzNnrV1/zK2Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYJgz-00000003t4W-2KR6;
	Tue, 01 Dec 2026 16:58:30 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 01 Dec 2026 16:58:29 +0800
Date: Tue, 1 Dec 2026 16:58:29 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: netdev-bot+sinfo@kernel.org
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>,
	Baoquan He <bhe@redhat.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Marco Elver <elver@google.com>, Michal Hocko <mhocko@kernel.org>,
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, maple-tree@lists.infradead.org,
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Jordan Rife <jordan@jrife.io>,
	Martin KaFai Lau <martin.lau@kernel.org>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin
 lock
Message-ID: <aw6MNUL7T91HLKZF@gondor.apana.org.au>
References: <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au>
 <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au>
 <auzOjphJ8DWpXwUy@milan>
 <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
 <179611528924.3305.7865859927988530147@kernel.org>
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
In-Reply-To: <179611528924.3305.7865859927988530147@kernel.org>

On Tue, Dec 01, 2026 at 08:54:49AM +0000, netdev-bot+sinfo@kernel.org wrote:
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

The same issue was triggered on rhashtable.  The UDP bpf path has
exactly the same setup so it is vulnerable to the same issue.

Cheers,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
