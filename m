Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611257;
	b=vUfQ9XdhzeBQDY0WK6F72C+4mrapfmSBpyim/IztDV83s4pZlIIcTewm3JCT2gZrN4PW
	 xKlPVYahYd8wj9DNa/uvUWb1tv86EgsgzxzOGNnUCs7ye/hY/d3cD+tAAUk+Mb9VdU2rU
	 s7QgwVeX65+WBLT0eHMxnoIUdbCuBCpqIO/CQT0EwJUFi4s43728rc5zh/8TUG5uL4i+Y
	 iBHYo6/dhrdb1yCGc8yvxcsUIq//Hku5eOsDz7M8cMfFqazeE4yGsAUJekYAYaIHykUWI
	 UD+5Q/Ja+3B4ZvCXgP7RATcJAAXk6GrYW9KnO4tileglWGiPQBf6yWKbJ47whDVKiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611257;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BHTk014HKyggrFu4EGV3lJSEQ+JbjCgHM3t2c5XZWyg=;
	b=u/PY3EEoO4SLWdS2iHXqURLBWmndLaAAl2r3R6kGliO3GKI8Y1knS9m3roWfAMDvq66N
	 gdqkjEztw06GmMkX6tL7lWJjTeZWpNYkBkq6JeWBrj9gSItiri/NLnCLLV4kl1S+Dey1U
	 Sh0jxam8Ps+vmjutEIauFo0ejvUsTU+1KH7QVQxPhj2LhoejpV73DBn7QsS19ex0HRAgQ
	 oNQ/YdtSx149kJ4TsXkSH0YolfM1zN8lDhlofcLjzZFBZfJyrKDZ2YXPEdgILdm5jwJQE
	 rmhE/4FgQKMQTQtuwd0442t1aZ9K2f+QL54suaDCNHxivT1+UOGuqqm5seE83p25pHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=MVEBek6s;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC8B606A31F;
	Mon,  7 Dec 2026 02:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=MVEBek6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=BHTk014HKyggrFu4EGV3lJSEQ+JbjCgHM3t2c5XZWyg=; 
	b=MVEBek6sXWz57v1oJsa/eDrieDcsFPDxqlLakDfNQX1jSwm0Aup+5QiXu5RoQyws/UWtDtroJdx
	ylL0sNLsBu/0+FTdmrC7QvernDcjpexPIbH128LDI4nMjnB602+7EOEHwW8Gnj8POF5PLEAo6vu0x
	JjJ+OwcEsS/4xnkr0zKjKDhEziKuFaqiQQ18qEBPDfo03JDLlrcRHlE829z81S6/VjOqew0/WrOgk
	GWoeTHXM0oB03FjXGHPhf9c7qJW55AMBTqCaNcXLMu++gPqQyB2WvSH6h/KosyF4Hqz6WMQ8zpR3I
	4QM6JWiLG0MuDNV4ozB/YTEMpHYMwUQjOPHw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOer-000000067yX-2b4b;
	Mon, 07 Dec 2026 10:40:54 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:40:53 +0800
Date: Mon, 7 Dec 2026 10:40:53 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Artem Novak <artem122novak@gmail.com>
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: tcrypt: avoid 32-bit overflow in throughput
 calculation
Message-ID: <axYctY4lmcigWlNh@gondor.apana.org.au>
References: <20261126055600.23172-1-artem122novak@gmail.com>
 <20261126060548.24746-1-artem122novak@gmail.com>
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
In-Reply-To: <20261126060548.24746-1-artem122novak@gmail.com>

On Thu, Nov 26, 2026 at 12:05:48AM -0600, Artem Novak wrote:
> Cast bcount to u64 before multiplying by blen to prevent 32-bit
> overflow when calculating throughput on 32-bit architectures.
> 
> Fixes: beb63da739f7 ("crypto: tcrypt - Add speed tests for async hashing")
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---
>  crypto/tcrypt.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
