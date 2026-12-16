Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400695;
	b=wswcD5e39dWWFlRnrNES2X7IBM70y1FawWbTlMZLdLCTb7TDHZ2ELIxz3dVIT6t2Jv85
	 VniNL7i8kkCgtgBgLszN+NS9beSmYwHnwABWDV0tSE57hcdj43ntGiuiXF3RHHLesADTj
	 qcIdrNLIUOFghIelcLRWcIMsptxqUh8+zxgHtFDQgxLEH5MWMAINrffM1O51dpcNSQZf2
	 /ptoF/IIRBAl0XkAd5zrO8FgyGIy21iakhd65auu80IM22fDKZg29VyZ9X3Hq3ksvJt1O
	 tdhXvSt2uwDcj/L0dnsR63eTU5F6uhT++SdA8jm1MjZcD/ECYUKdKDuSsPsYNjtQYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400695;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Y5GPS6rFp09vVs4/Fp6AccqCBbfht/dgaOvIjYx/rww=;
	b=tG0L6wG7dDNIgS0edRjQ9rY2pVnyL5M4JGdv4O5fCJVditacH2OLE/gNwyMOG4Dx/y5P
	 rVr9xr9NZLdAp/uBa1/UicUW0wh9yUL2G42yplkDHydc2GPJfHtxPPTg4bJngT2qCpCD0
	 Xr9UhAmR0aRJRtYVPDqCOf+o40DqEpEM53YIe1ScLYR02m2PhdBrM0sBxt2sML8mNWw7G
	 fsDIHdDqU/RpKMNJGma8DRkdBFJuHNL6Pvcpv+kETpf+J5/ft32T8ccMuCmcCfPWqL2vs
	 /GoUP2Z8Hi/ZyWAMKW4okiLodlWFzfl1qaUpjrOaVO9tJKfAUb1BXMGGt9aAK2vcPLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R83/4h39";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AD2606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 05:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R83/4h39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304001F00936;
	Wed, 16 Dec 2026 05:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400695;
	bh=Y5GPS6rFp09vVs4/Fp6AccqCBbfht/dgaOvIjYx/rww=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=R83/4h39JNeaZhDuIE4B2MtD5YTBKNfXjRIvk/FGQCgpYPdihssCB+fvQunEFQDOi
	 sJVXfJJ24lqtYnP0Ks5uZGHxMRziaXmo6jlZt3YohIlYdTpKv8nPwmjos1WkUd0kLw
	 wQVuZQF61A+bH/LB75BW1vvu6BsE5n6HzbZPF9Ga4up8EciiUnaAbjEfCcVGeUAtvj
	 gLb/YONCZ5vsFidkiutTpjU7wwbCrew0bMiN5J3Zm4sEiBDUnswBblnQzvjlRgRqxR
	 zXrKHCk4PJj3nKxVIqoj5u1iAZ+ulLc8zd3Jzq3vRK8YnrvDWHVYznIP8lMrUsg5YW
	 gqjcgYrJvk43w==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id E998BCE0812; Tue, 15 Dec 2026 21:58:14 -0800 (PST)
Date: Tue, 15 Dec 2026 21:58:14 -0800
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
Message-ID: <49690741-c828-4bec-a672-e1413fa2cc5e@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>
 <ayIOBJgh5OOBA-eS@gondor.apana.org.au>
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
In-Reply-To: <ayIOBJgh5OOBA-eS@gondor.apana.org.au>

On Wed, Dec 16, 2026 at 12:05:24PM +0800, Herbert Xu wrote:
> On Tue, Dec 15, 2026 at 09:46:07AM -0800, Paul E. McKenney wrote:
> >
> > Easy enough to do!  Naming is rcu_assign_pointer_unconditional_release()
> > might not be considered a friendly act.  Thoughts on a good name?
> 
> Sorry I'm terrible at names :)
> 
> > Left to myself, I would use rcu_assign_pointer_release().
> 
> Sounds good enough to me!

How about like this?

							Thanx, Paul

------------------------------------------------------------------------

diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index e498e21172da5..2d01b6bea079e 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -575,6 +575,23 @@ context_unsafe(							      \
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
+#define rcu_assign_pointer_release(p, v)					\
+context_unsafe(									\
+	uintptr_t _r_a_p__v = (uintptr_t)(v);					\
+	rcu_check_sparse(p, __rcu);						\
+										\
+	smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v));		\
+)
+
 /**
  * rcu_replace_pointer() - replace an RCU pointer, returning its old value
  * @rcu_ptr: RCU pointer, whose old value is returned
