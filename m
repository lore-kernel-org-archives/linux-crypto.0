Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476820;
	b=LNy2Ubtiz0AoLHhTY0Rhrse30HLsCIftwDGnfPB0aqiFZIftmdMtZZrNTYSQnuenZuJh
	 LVEoE4NN6b5zbtaqG9eoVkxIEDifA7DIFAOR4tHL36dInXoPIXY88UFO76+2ftv5lE9wr
	 yl2NEYUVjgCL8dKLAILA1Pp9BLoxm2UVPqleJoyw+LFUmXdtjMMHO1ymSOArb6+huvbbn
	 Bs1T+5G9u45ajbzh/Mw9ntE3MPTh6HTB+hSOsrDSCGZkn6ylIEaG1mbT1QZSNDHdha1vh
	 P/unX7UO/LQXmka0gzHuWU1gHyXUdR0ysLminGEOvSioGZxaZbKCDy/MBDKvp7+Ap1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476820;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8Nzf6SFbgqHOKO2IBQjP1IU1yTs2bELcu9/Xw+Rci8s=;
	b=N4ZBD0y1Q2MJdcvdfHuvMc2hchz58e+xwK0+XYT7r0mWrz2IsHxFF9WjFDwFz1mm6Jh8
	 yEgsUXsb5WeuGvgaZs7Sblc/s4Qh0/6dqPmdvk+o4suJshZilPwcZpXvdrXtjx/qId5pi
	 EHxsbrLamJAoDV+u49WSWJz5azRntVQeMyUK19tCJVswjwV3Zu0gBEi4pnc1DKW2xAYSC
	 YoFTqvXmtb6dcwzJdY9ojrM3X9uOE2RgC09Bv+b/nVJPR6HyGIijmPw9MUURcUeNqV/TP
	 bJ2/d2NOt2tOysKR7zkuYvMvDhd7hH4oC7Kw65QvQcBsENQJBVuQpy/aiLvmPfKdoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KG8rUTsi;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089E3606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 03:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KG8rUTsi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=8Nzf6SFbgqHOKO2IBQjP1IU1yTs2bELcu9/Xw+Rci8s=; 
	b=KG8rUTsiS8xjJJgVIjUUQH6FABHBDuavzywdmQcaGTpysP0Gqjd8gZdQvUc25c8+YMr3r/SGkoS
	PeXkZoGPt/s0VELLLOOh1t34PoxeuMpNApGqX2Q6xuKdPcl3hEUWNP/oRcAfExPzJuvyInAu4fxNJ
	1F+u+b7MGrXEqTjC1vNUwxCcGGG9zS7ugScdW/eFnmut2tZ4BImyGc7fT9S1s8jm4HF4Cs8VvlA7L
	/oMP/gfCII/U/Ghou+lghnEnhLrvZtDgJRUlqQmoqu5ED5bvO1qT3kWzHYN0gERrk4wTqSa/a1kF3
	k5CfM79fzcU9pSgdqQMjy2Uj8iMUr9/SFj3A==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe1pM-0000000AANK-2dKh;
	Thu, 17 Dec 2026 11:06:45 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 11:06:44 +0800
Date: Thu, 17 Dec 2026 11:06:44 +0800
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
Message-ID: <ayNRxD3FjH2twXrW@gondor.apana.org.au>
References: <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>
 <ayIOBJgh5OOBA-eS@gondor.apana.org.au>
 <49690741-c828-4bec-a672-e1413fa2cc5e@paulmck-laptop>
 <ayJO8jx0OAqs3HFq@gondor.apana.org.au>
 <abd82cc7-a53c-485a-8160-32505bc876be@paulmck-laptop>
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
In-Reply-To: <abd82cc7-a53c-485a-8160-32505bc876be@paulmck-laptop>

On Wed, Dec 16, 2026 at 09:27:47AM -0800, Paul E. McKenney wrote:
> 
> If we follow the normal RCU processes, this would go into v7.6, that is,
> not the upcoming merge window but the one after that.  Does that suffice,
> or is more urgency required?  For that matter, would it work better for
> you to take this patch along with your use case for it?

That schedule works for me.  I have wait for the two existing buggy
rhltable users to be fixed first, so I don't expect my patch to land
until after the next merge window is complete.

> commit 41568136b42d7dcc8180b25076450bc0d3358604
> Author: Paul E. McKenney <paulmck@kernel.org>
> Date:   Tue Dec 15 22:01:40 2026 -0800
> 
>     rcu: Add rcu_assign_pointer_release()
>     
>     This commit adds a rcu_assign_pointer_release() macro that is like
>     rcu_assign_pointer(), but which does a smp_store_release() even for
>     NULL pointers.  In contrast, rcu_assign_pointer() does WRITE_ONCE() for
>     NULL pointers and smp_store_release() only for pointers that it cannot
>     prove are NULL.
>     
>     [ paulmck: Apply feedback from Herbert Xu. ]
>     
>     Link: https://lore.kernel.org/all/20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu/
>     Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

Acked-by: Herbert Xu <herbert@gondor.apana.org.au>

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
