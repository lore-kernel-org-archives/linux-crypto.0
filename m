Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325678;
	b=FN2OVsH91ueFKT0O5rsttomTW5/zXFM7BgUn9fLpHBMlLLGLMsnJzq1AV4uLOjWLgrYl
	 lIBlcp+n3eOsF2m5rDOQG60boACL1idiJkYwPmVhl/qX8m+LwfmrG/g/scCHNIilVpRSO
	 uR2EWvhjkEWwZKY+eZnmntuMDP1qhAjVaQa75Y3HxBXp9pTNvkaxLe85gQbtbqoq3s4Ua
	 4zL8GLEL8ZTlvlnj4Pxdv8tqcB6/cbTCgFvYirP5BXF0u1roU+k9Xl1NXgL3YH6kCGHLl
	 fjTy++P9JbMJ9jWieQOJDfb1VgPNhV+aGgjCqDPyG9pKD7nIcaOeTlKs2pqB5OIzgkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+skyLx9OxnwGq/MBUzC5nM/Pe0ukPdcfqKWLqG6S+Sw=;
	b=WIn0ziafrrvFGK02iaLdnOizyMIJUByv3YF6GMrjAOXLAahVAeFfExVdeT3nFjOd75Sa
	 U0BHbD5oOvVyg6sHlwzDPuJMmD21SH/qsmc98hVwmarJO1dwhbiCYjXrNX3mywGBm+z+G
	 hVoL5emJUme6n6YsxUwLyQ3M/xi+aHdL2c4Bphg95jQjPMM1YrHnI6dKj5mkYV4zK8xD7
	 68O1G3XDWEm+IzGPhhaAf+xA36U0LyQ3dK8cJbj7JeKejltjz6kmCRrEclu/y9Tesk8SS
	 IfdIgPkrPYnRqCc8APRESBIj6BL61VX5Skx+NdsHueOfAnmWIe9lT3uJZZI+eeSY38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=NB3P1dyx;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3A4606A31D;
	Tue, 15 Dec 2026 09:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=NB3P1dyx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=+skyLx9OxnwGq/MBUzC5nM/Pe0ukPdcfqKWLqG6S+Sw=; 
	b=NB3P1dyx6nYcwu3vEOeqpqjdms3HZZ6F3mDE7sqDJDlyXjyiobnNzyBpT+pGbaQcFOzIVNGMq6F
	YTodjpCuOmUU7xygZg/1y/q55ceEC9eEKq4vy2t70zzu6yAlJDb4G26E5UB+ij2ULZ8iMRNI9hchP
	MizmqYDFYNlyI5iv33FO4DEwFRu6vkZsv/Ab/fC3+fgoQoKj/yxfj7phzRjnZJHr9YRfsM3EbF477
	d8WDPAfzgJrOXfyctze699bTtOu0hOrwWgW3Ri0COJ+nOtEi5j/fmQLqniq629mCpYXWbMpovKCWe
	se6xGsHdh/aqZwxBsoxSpdtwLTAfBBsq7tVg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdOVj-00000009PZP-3ycM;
	Tue, 15 Dec 2026 17:07:53 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 15 Dec 2026 17:07:51 +0800
Date: Tue, 15 Dec 2026 17:07:51 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: sashiko-reviews@lists.linux.dev, Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>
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
	"David S. Miller" <davem@davemloft.net>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: netfilter: nf_tables: Illegal reinsertion into hashtable without RCU
 grace period
Message-ID: <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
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
In-Reply-To: <sashiko-outbox-270234@kernel.org>

On Tue, Dec 15, 2026 at 08:46:05AM +0000, sashiko-bot@kernel.org wrote:
> 
> [Severity: Medium]
> Can this also cause lockless nf_tables chain lookups to spuriously fail
> during a concurrent chain rename?
> 
> In net/netfilter/nf_tables_api.c, nft_chain_commit_update() handles a
> chain rename by calling rhltable_remove() on trans->chain->rhlhead,
> swapping the name, and immediately calling rhltable_insert_key() on
> table->chains_ht with no intervening RCU grace period.  Lockless RCU
> readers such as nf_tables_getchain(), nf_tables_getrule(), and
> nf_tables_dump_rules() traverse table->chains_ht via rhltable_lookup()
> without commit_mutex:
> 
> CPU0 (nf_tables_getchain)         CPU1 (nft_chain_commit_update)
> rhltable_lookup(&table->chains_ht)
>   walks bucket b1
>   inspects C_rename (mismatch)
>                                   rhltable_remove(C_rename) from b1
>                                   swap(chain->name, trans->name)
>                                   rhltable_insert_key(C_rename) -> b2
>                                     (overwrites rhead.next)
>   follows C_rename->...rhead.next
>     into bucket b2
>   hits NULL, returns NULL         <-- misses unmodified C_other
> 
> Without the nulls marker retry loop, rhltable_lookup() stops at the end of
> bucket b2 instead of retrying b1.  Queries for an unmodified chain in the
> same bucket as the renamed chain then return -ENOENT or omit rules in
> nf_tables_dump_rules().

Hi Florian:

You are not allowed to remove an entry and then reinsert it into
the same rhashtable without an RCU grace period.  This can cause
concurrent readers to miss entries.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
