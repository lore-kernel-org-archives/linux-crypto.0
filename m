Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115156;
	b=hD1ZINo+EIvYUZOZ04xlnekWogSYFImKSeo2/JfqI6DGg0ZhpBv1RSP6L8Vzxt8oZy3T
	 JogFLX7L9U7E30Lff7JNNSPh/pWsD+0WIp7ZFcur3NdLO1cbimOlmUiueXK5BG5jFUNmf
	 NRIXoI7f6ia0LuZA3VejOdX8ilnm5UwWHAtE8PiVBThtkKLyq3JGIbuoCX6Hi9CiY3ok3
	 nVjiCKa83HUAHaIlKtDsAHeajAByCI488qtcwKS8/AwBQX0xoxFNKQDElX7UMd3Ib+BNv
	 gB4BUDPLRksfe5NFiN7cD8P+yNEJQX3YskbEeRkh2chtX6bYpW2oyg82J0VYtxcP82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115156;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=59uiB6+/nORCQmNDo43rB99fTP8Wgk154TrSMB6eOWc=;
	b=IwOYIUeKaN7tzpXAG24qgsf6Gum3FYQqAcyKEDyowFQ4TuZWNagmDFiCe1nL5ZjFi9zs
	 N9G1/1qZVwxg41Em9t5KcV2iH2AuKRXvmMxMrsQ/zYZ2XB8iuyKfp/HbgXvlAh2wO8LMK
	 cptAR0M06QBqf4IjhY//frFHbnc6ZSBIQUX71FW2KK9HXpDTlafaSWvTY+i8aKgRnulg0
	 EA81s2SoTKhpGykwKBRul51dlNwWG08bhu29ZzWmWzvMNwNPmcDElXjqu4G4JdARSx0Dv
	 nRHrYpkT90rdQIwXYnNTXI9ViS1Pumb3DZw1v+zHu+FmlhimCXh19T46r+yzT3U6hQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Z7zDfO21;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA011606A31A;
	Tue,  1 Dec 2026 08:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA011606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Z7zDfO21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=59uiB6+/nORCQmNDo43rB99fTP8Wgk154TrSMB6eOWc=; 
	b=Z7zDfO21dtlvkeZGvKf5C+1xxW/p59EDi1VwOBaz6TNsNwTr+VrJBlRc1CzYnj8qVlze4oQ70Tq
	UtpVcVGluwOXXCQaicGmH0tClDb0sTjC61I4UbOnszJkIZT00CRo0Q/7fdLOL5hnORF2V3nYgtYTz
	DLdJdlIWVG4g53zuq0D+6o/nsnFOTiz+cEnuTyOXe8HpFX6SUTn7zQ4v0xUxzC5E1tP8KxQFKeLlz
	9wj3+icVxoi6/UoYMsucrQtwef5wBeRdQZLnpFKm7itTR71mvVw5zksQ9bPjm1iLgAEwrz0z+rGf5
	LzDI5fiHzaJeJMge1Ai8kBOwnhMQLsmxmhcw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYJaz-00000003stP-2nHD;
	Tue, 01 Dec 2026 16:52:18 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 01 Dec 2026 16:52:17 +0800
Date: Tue, 1 Dec 2026 16:52:17 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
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
Subject: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
Message-ID: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au>
 <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au>
 <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au>
 <auzOjphJ8DWpXwUy@milan>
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
In-Reply-To: <auzOjphJ8DWpXwUy@milan>

On Thu, Nov 05, 2026 at 07:44:30PM +0100, Uladzislau Rezki wrote:
> On Thu, Nov 05, 2026 at 04:51:39PM +0800, Herbert Xu wrote:
> > On Wed, Nov 04, 2026 at 12:11:24PM +0100, Uladzislau Rezki wrote:
>
> > > net/ipv4/udp.c:
> > >     err = bpf_iter_udp_realloc_batch(iter, batch_sks, GFP_NOWAIT);
> > 
> > This looks buggy in exactly the same way as rhashtable.  It's
> > called under spin_lock_bh, and the same lock can be taken on
> > the softirq path on another CPU.

Since we're not making any progress on resolving this within kvmalloc,
let's fix UDP to not call kvmalloc with GFP_NOWAIT.

---8<---
Even though kvmalloc was modified to support being called with
non-blocking flags such as GFP_NOWAIT and GFP_ATOMIC, it cannot
do so safely when used inside spin locks that may be taken from
soft or hard IRQs.  Doing so can lead to dead-lock because the
kvmalloc code takes naked spin locks without disabling soft or
hard IRQs.

Fix the UDP path to not call kvmalloc when BH spin locks are held.

Fixes: c6307674ed82 ("mm: kvmalloc: add non-blocking support for vmalloc")
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..613ea92e95b1 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -3886,8 +3886,12 @@ static int bpf_iter_udp_realloc_batch(struct bpf_udp_iter_state *iter,
 {
 	union bpf_udp_iter_batch_item *new_batch;
 
-	new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
-				  flags | __GFP_NOWARN);
+	if (flags != GFP_NOWAIT)
+		new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
+					  flags | __GFP_NOWARN);
+	else
+		new_batch = kmalloc_objs(*new_batch, new_batch_sz,
+					 flags | __GFP_NOWARN);
 	if (!new_batch)
 		return -ENOMEM;
 
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
