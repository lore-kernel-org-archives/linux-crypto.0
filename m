Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442067;
	b=UUmca8MCExtAGxP2x92d2ngLQpt4dNtnbbxMGBZ/Tv7VzbR9P2mC0LBh4kCn3M1Ek5fn
	 c+dScv0qjzjvWEg8YsArlaS2PdngEV1gtR5SKOm0eYvjxgXEzFgTxtgYwyEQZ6m6IIFDF
	 Ki1fV9N5oNIyCnL0Cv5rwtIDPd3h53oRcVqSDNje8vrghNl49Ny6SpL1mK9gI1lhn7976
	 Cnl+dA2xkP5naGZ1GGG486SUZobVxqOmlHG48BeoW0r4TRilRCO1KwPjGJLKb6tzgBdsJ
	 Airf5p8xtAR7R8jwhwuO8tHr/Uh/Re37ervPyh1Bq4xf9TQ9HQHFFzJQdfa6IuNLMvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442067;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=576b/ST/JAKpPUAyRsYuyoTyNb9AP7c2is7DYP91htI=;
	b=vQXU2KitDpy7ymSaO63TtVN88Mx6f0AbPq2xSmC4Sl5WHsHFbpKirEoYfh92887Ypo2k
	 nIaZx+iItAqM+qtXBhXnJV6pX/RgS5l58CgHoWEyEv3PAbb/384dou8Z7hOhzS7yIi7+k
	 GDcYTiXLxTMIaMiE/ury266mLkJZV4EzvdvhjXDlovXQXgxWSsQJWn91nz9tzuVmc7Rz/
	 ky2sTmxuIzdDM5cc1AAr7+BIZlKWfcxiM9Erzp+FyYIKiBawf/zShF3WaE2VyG7DO0EH7
	 hvonQL408ItYEWpB+2NqnC58zDJk+E9tSLBmBYpUO/gRprP1neDCPstQFOEPrZr7knQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TE6ohOjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A434606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TE6ohOjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DFF11F00936;
	Wed, 16 Dec 2026 17:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442067;
	bh=576b/ST/JAKpPUAyRsYuyoTyNb9AP7c2is7DYP91htI=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=TE6ohOjHynvGTM/w70BEuOCdIIM1Lm+uyHG3MALWHr488ztgIdqOiMF36pC8Q9PGu
	 3qvNCraxVw0uK1uA35sZw6nEdqsinN80nFDxUZvZxeOIignN/rNEbJDS1WZR7ZykK3
	 R8f482A9leaquuFRJAJ/eVeFfKmdaLVl/n0mRB2i3wvzJvMh0uSibgjxvkzO3jYKVD
	 esjZPsGgAMM1yNIfkihFtBTBRaFyeKKeaGDKPMoOef9li+2QIElgqAfOZ8bLni7F6f
	 Q4m85GACYJ9jQ9XcyyXGFE2Ewbcq6cAtbmA1MnpZ3A9cZYM+t34yrdec4zPSDSjqyB
	 ox5YcOX0DxNyQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 07BDDCE0B4D; Wed, 16 Dec 2026 09:27:47 -0800 (PST)
Date: Wed, 16 Dec 2026 09:27:47 -0800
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
Message-ID: <abd82cc7-a53c-485a-8160-32505bc876be@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>
 <ayIOBJgh5OOBA-eS@gondor.apana.org.au>
 <49690741-c828-4bec-a672-e1413fa2cc5e@paulmck-laptop>
 <ayJO8jx0OAqs3HFq@gondor.apana.org.au>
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
In-Reply-To: <ayJO8jx0OAqs3HFq@gondor.apana.org.au>

On Wed, Dec 16, 2026 at 04:42:26PM +0800, Herbert Xu wrote:
> On Tue, Dec 15, 2026 at 09:58:14PM -0800, Paul E. McKenney wrote:
> > 
> > diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
> > index e498e21172da5..2d01b6bea079e 100644
> > --- a/include/linux/rcupdate.h
> > +++ b/include/linux/rcupdate.h
> > @@ -575,6 +575,23 @@ context_unsafe(							      \
> >  		smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v)); \
> >  )
> >  
> > +/**
> > + * rcu_assign_pointer_release() - release-assign to RCU-protected pointer
> > + * @p: pointer to assign to
> > + * @v: value to assign (publish)
> > + *
> > + * This is like rcu_assign_pointer(), but without the optimization for
> > + * NULL pointers, so that all pointers, including NULL pointers, are stored
> > + * with release ordering.  For more details, please see rcu_assign_pointer().
> > + */
> > +#define rcu_assign_pointer_release(p, v)					\
> > +context_unsafe(									\
> > +	uintptr_t _r_a_p__v = (uintptr_t)(v);					\
> > +	rcu_check_sparse(p, __rcu);						\
> > +										\
> > +	smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v));		\
> > +)
> 
> Since the conditional is gone, the local variable for v is no longer needed:
> 
> 	context_unsafe( \
> 		rcu_check_sparse(p, __rcu); \
> 		smp_store_release(&p, RCU_INITIALIZER(v)); \
> 	)

Good eyes, thank you!  Updated patch below.

If we follow the normal RCU processes, this would go into v7.6, that is,
not the upcoming merge window but the one after that.  Does that suffice,
or is more urgency required?  For that matter, would it work better for
you to take this patch along with your use case for it?

							Thanx, Paul

------------------------------------------------------------------------

commit 41568136b42d7dcc8180b25076450bc0d3358604
Author: Paul E. McKenney <paulmck@kernel.org>
Date:   Tue Dec 15 22:01:40 2026 -0800

    rcu: Add rcu_assign_pointer_release()
    
    This commit adds a rcu_assign_pointer_release() macro that is like
    rcu_assign_pointer(), but which does a smp_store_release() even for
    NULL pointers.  In contrast, rcu_assign_pointer() does WRITE_ONCE() for
    NULL pointers and smp_store_release() only for pointers that it cannot
    prove are NULL.
    
    [ paulmck: Apply feedback from Herbert Xu. ]
    
    Link: https://lore.kernel.org/all/20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu/
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index e498e21172da5..f715f7d276c88 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -575,6 +575,21 @@ context_unsafe(							      \
 		smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v)); \
 )
 
+/**
+ * rcu_assign_pointer_release() - release-assign to RCU-protected pointer
+ * @p: pointer to assign to
+ * @v: value to assign (publish)
+ *
+ * This is like rcu_assign_pointer(), but without the optimization for
+ * NULL pointers, so that all pointers, including NULL pointers, are stored
+ * with release ordering.  For more details, please see rcu_assign_pointer().
+ */
+#define rcu_assign_pointer_release(p, v)				\
+context_unsafe(								\
+	rcu_check_sparse(p, __rcu);					\
+	smp_store_release(&p, RCU_INITIALIZER((typeof(p))v));		\
+)
+
 /**
  * rcu_replace_pointer() - replace an RCU pointer, returning its old value
  * @rcu_ptr: RCU pointer, whose old value is returned
