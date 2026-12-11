Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991052;
	b=NWGaHfyi62iLfgnRiPTDEl1NQfGsrb48FGpxXXLBzd+0w0wPE/qpJfzndrKbLx9eGjx5
	 1jMlYNeXRw7iaphH5TGUsxJtuW10Cqb8N2Vur4EHaMPjyVn1V6ejoRAX+gudTVLXTbKrr
	 cEo1T89Gm/sgCGFksyjNOGYzidsuQPjjs6rfLJMup6XyuXBfPRXOhDBHuCXPMJ2GKdE6v
	 DciOJ4OmFDyXrEu4lB/2j8g91Pmumm9Qyjl5dlZW5lAI96o1LUl9/2Qd2AT3LrYAb5gY2
	 TJ3RADew8vFCwcO9b0AA6UnrxqQ5YMAKx9FL1+GeZhC8MgBhcqaaxK+anhe4FNFZTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991052;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dq01yB4iVjShTAOqsQe6rNE5GJC6/e8hdB+AalC61Gg=;
	b=bs/nHsvObhtY+aGjsd1xjovndjgB3AiCNThM1pR+zDIA5x1xagOYCBTulbqSfOeb6mzl
	 WTAH8ARWgBAdJIYTf6lgF2pNqkeewY+WaIXVThCIztUnT1fyVTK00Pb9owbFni22tJh0c
	 4xKJ2BvuMTbXW8prs/rYROAu7hBZ2P4ccgxr6U6WPv+/f7+KBMS/XZiUpRfUOdH39In6T
	 KyQTSoZEvutzDY9Nb8WnNMBS07qMgiWJa227M+iI4vDSHCczDfkDX/JDdUj/vJUcQfInQ
	 45HKiWHH9/OO+sUyupqDG8NVv2o8PUdJPltvyhsNyRSRZN0eXPoAWJhcjwo59L2am7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KjIG3WS0;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FD7606A32E;
	Fri, 11 Dec 2026 12:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FD7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KjIG3WS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=dq01yB4iVjShTAOqsQe6rNE5GJC6/e8hdB+AalC61Gg=; 
	b=KjIG3WS0vPlY4XDpyWXUUAtn7/pnJqyfrirVCZ8zOLE/uGHeZbd2UuthFxnqObUVrgXaDDQBX4b
	t6FnT/TUHO4mx5T9E+C7f2zjeAckidt+k1gtNNZl0J9ovmUoEPTNef3pe3TyFmlHh+ZzNJC5MyKHY
	sNIyes7UpeNZvWDHtHso/5I3CHGOldKD9gwE8D8OmLTRPEzoXS0XuvKlI20QqKeNMGcVX/sqa3uRi
	a0GKpr8Moz1jicnGNlBzAul4hyNMZNAYM8fS1liVuiukcnMUJeUnS5zKBdOh03XLUAeWJ+0EnNe3Z
	NwoMBj0mvmtaJUANe7yI7ADN7PhEgEFKPsTA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzST-000000082a4-3ycN;
	Fri, 11 Dec 2026 20:10:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:10:41 +0800
Date: Fri, 11 Dec 2026 20:10:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: zzjas98@gmail.com
Cc: "David S. Miller" <davem@davemloft.net>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Yang Li <yang.lee@linux.alibaba.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: nx - Fix double of_node_put() in
 find_nx_device_tree()
Message-ID: <axvoQfNSyMxBb0TP@gondor.apana.org.au>
References: <20261201-kbug-l002-nx-powernv-v1-1-88a8525bb802@gmail.com>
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
In-Reply-To: <20261201-kbug-l002-nx-powernv-v1-1-88a8525bb802@gmail.com>

On Tue, Dec 01, 2026 at 02:36:44PM -0600, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> nx_powernv_probe_vas() walks the children of an NX node with
> for_each_child_of_node_scoped() and passes each child to
> find_nx_device_tree(). When the child is a matching NX FIFO node and
> vas_cfg_coproc_info() fails, find_nx_device_tree() drops the child
> reference with of_node_put(). The caller then returns the error, and
> the scoped iterator drops the same reference again when it goes out of
> scope.
> 
> The helper never took a reference of its own, so the put there is
> wrong. It was correct when the caller just returned, but
> commit 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
> added a second put in the caller's error path, which
> commit f7738c07b5fe ("crypto: nx - Simplify with scoped for each OF
> child loop") later turned into the scoped iterator cleanup.
> 
> With CONFIG_OF_DYNAMIC the node refcount is decremented once too often
> when NX VAS configuration fails at init, which can make
> of_node_release() complain about a bad of_node_put() on a node that is
> still in the tree.
> 
> Remove the put from find_nx_device_tree() and leave the reference to
> the iterator that owns it.
> 
> Jonathan Cameron pointed out this double put in 2024 while reviewing an
> earlier conversion of this loop to the scoped iterator, but no fix
> followed.
> 
> Found by a static analysis tool.
> 
> The fix and this changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Fixes: 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
> Link: https://lore.kernel.org/all/20240204210804.0febf2fc@jic23-huawei/
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The put is removed from the helper rather than the caller because, since
> the switch to for_each_child_of_node_scoped(), the caller no longer has
> an explicit put to drop. The same one-line removal also applies to trees
> that still have the explicit of_node_put() in nx_powernv_probe_vas().
> 
> Testing:
> - Compile-tested on powerpc (allmodconfig, W=1):
>   drivers/crypto/nx/nx-common-powernv.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/crypto/nx/nx-common-powernv.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
