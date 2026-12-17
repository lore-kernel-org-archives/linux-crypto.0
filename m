Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483708;
	b=bOHAJlaQNS0iz7i6RrmhjtAo/cUHGfhvG7+9iwIkkLU7ERAJWmkl5/NGOQKKUCy9ERFD
	 JVe1revtStjzFXGnrJEPrN37PhJyo61ZWU6I16RP7AShN76M96GepmSn1x3/CvtK9RJx2
	 fjYX9QEIoBTjCG6GXkHd/77D/Le+FcJMtHZ+oHhc2ksiNT6B04ISnmUzJnIPvayg1qcpP
	 gkv9v1JoruSZFIWYw62fv0DWGpgVLYJwkOCVBIkrEXdKh3adFirnbJv/FVvaUm9nRU3x4
	 RdHS88WJ8A9YPdM+lSP+jDf+NwtPqUUWGaYFkUBT/3e1OrBrs1IxpvKktvN894QlP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483708;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BDFWA8XvhsayVpJAyl7gy2gl1TS1l6CYh9jLvkdrzJA=;
	b=jQ4yV66m623YTUSKEerGMEeKIYGtub9IXSOPJ/NVL9HsXcaOpJdFIB5x71fcmuITihqF
	 Mq7eZ8KuETcXZTDodrV2+TluFWYzTEki2CkdWcpj4/8yql8qMTSr9PB9FBzbjAeHvXr6d
	 YRziAoRyKlM12UUWA1QsH0GH6Hy5/ZzBMXArnmj1JYLy5wxqr6r+Jlb3KsdnCBsjBSeDt
	 EvhQcyM80QjNZzWdSVmwq5vAR+GAxO7cZYcW2OwZioEizex7IRxvwbG9I0h3xIOZlaGsx
	 n5slrZXYMO1p/fk4w353MR3N4tLFfgDh5Fat0qw7i5LNMYv6pY7FndC2ERTYtDm71iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjW1ymyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A95606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 05:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjW1ymyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECB71F00936;
	Thu, 17 Dec 2026 05:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483707;
	bh=BDFWA8XvhsayVpJAyl7gy2gl1TS1l6CYh9jLvkdrzJA=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=kjW1ymyBatr9DF9FNQ0AJLABCTo2d7JfWFt3ZsDg6GcPiCAKbsAa7MHEptGbBT5/1
	 VzT5XAkRKCP82+Uwwd2LntWIyFlMOkSGxeWjHUMeL5OX1AKNi09HfO0AbJY2c19KW/
	 Qt5Z8AYamJ8bAtDqhkhXC3q81xtFdLywsoqTC0H1UhGBbyzG1vFDR460rFqZ5wydUB
	 cBcvyE/yadlXE1/LE+/RylGLb4eRzPMPK9Be9PXYvBLxA9JlRQkHlZ6Qjd76DjpSTI
	 OfE5wk7x16V5c5q39C7DN+Y/drEzzgNOvBsT42B3CVF3OV9e/ZoBl5R8d32isSyPzg
	 knStAeD+xRWwQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 52150CE10D6; Wed, 16 Dec 2026 21:01:47 -0800 (PST)
Date: Wed, 16 Dec 2026 21:01:47 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>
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
Message-ID: <bdc135f9-90a5-43e0-9758-bc653bbb0f85@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>
 <ayIOBJgh5OOBA-eS@gondor.apana.org.au>
 <49690741-c828-4bec-a672-e1413fa2cc5e@paulmck-laptop>
 <ayJO8jx0OAqs3HFq@gondor.apana.org.au>
 <abd82cc7-a53c-485a-8160-32505bc876be@paulmck-laptop>
 <ayNRxD3FjH2twXrW@gondor.apana.org.au>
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
In-Reply-To: <ayNRxD3FjH2twXrW@gondor.apana.org.au>

On Thu, Dec 17, 2026 at 11:06:44AM +0800, Herbert Xu wrote:
> On Wed, Dec 16, 2026 at 09:27:47AM -0800, Paul E. McKenney wrote:
> > 
> > If we follow the normal RCU processes, this would go into v7.6, that is,
> > not the upcoming merge window but the one after that.  Does that suffice,
> > or is more urgency required?  For that matter, would it work better for
> > you to take this patch along with your use case for it?
> 
> That schedule works for me.  I have wait for the two existing buggy
> rhltable users to be fixed first, so I don't expect my patch to land
> until after the next merge window is complete.
> 
> > commit 41568136b42d7dcc8180b25076450bc0d3358604
> > Author: Paul E. McKenney <paulmck@kernel.org>
> > Date:   Tue Dec 15 22:01:40 2026 -0800
> > 
> >     rcu: Add rcu_assign_pointer_release()
> >     
> >     This commit adds a rcu_assign_pointer_release() macro that is like
> >     rcu_assign_pointer(), but which does a smp_store_release() even for
> >     NULL pointers.  In contrast, rcu_assign_pointer() does WRITE_ONCE() for
> >     NULL pointers and smp_store_release() only for pointers that it cannot
> >     prove are NULL.
> >     
> >     [ paulmck: Apply feedback from Herbert Xu. ]
> >     
> >     Link: https://lore.kernel.org/all/20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu/
> >     Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
> 
> Acked-by: Herbert Xu <herbert@gondor.apana.org.au>

Very good, thank you, and we will push it along.

							Thanx, Paul
