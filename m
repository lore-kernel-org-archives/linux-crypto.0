Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986657;
	b=Bwd47m+N1nmzV9nKYBgppHKW2RIryZAkPM5D5rgBpYiXLXQkAu1RRuUGQ+uan9/bAotv
	 7beiX8DICUk+JfkjwoLb1PMv98z3EGQ3G+A4d1kfZ4zzT3u8CKKKKUV/Sf1kRB/9WMTQ9
	 nGfsvQqLMa5fV81V7DN100x6A3RriF1E0Ji/jYWTgQ6wNc7NxDcdiVLnnyG/qesF4geR8
	 g6lsLpPwWNv7N4GeKpdJ1HV5FDUUiIo5rDvQec0q/Qh6f6xZb4ceEX3ZgfjUvZzFA4s9d
	 fCVPqOtiObcdVLolkH0OGOmYqi4bb/JPhxqjdS5zqIzfr/Uodzc/G8HQ5eqUU8B5Ohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986657;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Wu7CSVmx6nek3u2W4/1Uqf8yHM2lBJhxxbg2VoyUdzM=;
	b=hQsABEyJpqpaA7T4rDvBWLlmZ8Go1zveXXv2A9xTvDk12pUgBWCS3ODs4D45H7E/+eqd
	 Wxn90irvb5I49BE4zQoY7ETdamwfdxZ79+NK4G3vJ3dOGQxSqCcbp1tUdKJyWzJLForKZ
	 7ngcKwo6vtD7apY4kh17Ra2v2Yz4z/CsTrz3WxUGvr0HmKgTOPi2MLZYXiLlfAr4lTDbk
	 58gcwk/WRxdBPWUnrmM2yXuYQH+3fSd4fNynaSjRpq+iIzJRU7h+lqFjLEjF8vXoDgjmk
	 +3hDzbc/KtmuXAoXOPOTtxRY4+FaooJWYs23Fk0Forh6qZAWlgbp379kXzwK24HYHyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=CrTi50EH;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261AA606A31A;
	Wed, 23 Dec 2026 00:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=CrTi50EH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Wu7CSVmx6nek3u2W4/1Uqf8yHM2lBJhxxbg2VoyUdzM=; 
	b=CrTi50EHxLTuKhAepDACVCHwWqYSay2MbMFxMCykxE9VRkbEpolTzDeXFD9AaFTGDIl0bROtNqB
	soRJ8bFJFbDM3FYp2I2TmR+KuGVu4Hy/ZxLEPk+b/joNzW79tMJ33n2DftH08XRNdjAwX7mIOs9pN
	RJJRaqp11hMJUd7TmV3Kmg0hvBbM+sARUNRzVHJRHTS1alFep2NstYNFVXGWl531n1UGfDN7BWFwy
	OxrBzsugGxSL85uWjbuzSqDVZAwAf9qOIfdrrIx6BXWe3clUF64ADv+ibKtvLjyBJX8lf6Cx3xA4a
	QXf6FZNIweqRMrHwOVw2oU8oAS3TF6a7TrxQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xgASa-0000000CJCE-0eog;
	Wed, 23 Dec 2026 08:44:05 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 23 Dec 2026 08:44:04 +0800
Date: Wed, 23 Dec 2026 08:44:04 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Thomas Graf <tgraf@suug.ch>, Andrew Morton <akpm@linux-foundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	linux-crypto@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rhashtable: Serialize table publication with walker
 registration
Message-ID: <aysZVA7maNccGdum@gondor.apana.org.au>
References: <20261218023826.81764-1-fanjingbo1@gmail.com>
 <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
 <CAEfkMD8+LbP1G7zepv2CD-dbmRYNkyEBFXJb1q8CAC3J9W61Fw@mail.gmail.com>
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
In-Reply-To: <CAEfkMD8+LbP1G7zepv2CD-dbmRYNkyEBFXJb1q8CAC3J9W61Fw@mail.gmail.com>

On Sun, Dec 20, 2026 at 06:46:05PM -0800, Jingbo Fan wrote:
>
> On SMP Alpha, even if we load ht->tbl just once and get new_tbl,
> list_add() can read a value of new_tbl->walkers.next that predates
> INIT_LIST_HEAD().  It uses that pointer to update next->prev.
> The mb() in spin_lock() precedes both loads.
> rcu_dereference_protected() omits READ_ONCE(), which would put
> an mb() between them.

OK so this is specific to data-dependent barriers.  That's what
your patch description should say.

Please also include the rhashtable_flush_and_free fixes together
with this as a single patch against mainline once that hits the
tree.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
