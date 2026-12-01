Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167107;
	b=UlGEdl5D+6kAf/63vszOE6aRbIAvz17yVxiwzCuYGPYmxBko0a+pcTR64tvt5rAQQh0u
	 9GnreW1W0AtGvdwUNmcuomO/qb8xiPC6KuxrkAs6ZYQjfS8sj/5eTCxRaWoWp1XYKlTZr
	 ZH2GLeCoLtocw9cjYQAdfPiDF5N419qRC6YHRiU/MAASbXeV4/8SFws3+caA2cqG/1MN9
	 /x6OcCokVdzhM0kAK6uwZMEDBizw26weLq16N+Go4q9DcQbJmXHqUMWTkOnb5sAnUj6qB
	 SE7d1+kt0P5yKTYXMmpUtsU7UAMd8q0kATRZLCsR4TZTUTyVPdfVHhcxg5VQ0uioraw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167107;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uCfOU1H3Sb+u5HmQ3cpODRWHDmONLNVFKckc4P3s99w=;
	b=MEI1mnrcs68xzCH2q8Fhw0u8Rwyd+F6UiiscJui+mK2Sc1O0bHYxMiIhkZ1P4t14UkNn
	 aSpsZ8DKtBRobIuXNlpX8Oj7lDtLkY8TLTItdWKsUhNQloLMTJMoE03WZJk8FPCM5u9lA
	 IFWauUJtSfTWTbblxjk8kGAuxCyXOZKysKMa7rQ+BleFqW4lgyVEo1BiwE91ewzEN9aTt
	 NVIXHlDR51m/keMbNHug1uMkZZU5jYPHnUv7nwWsPvYwLDTqbbO1wH3z/dCYA8/wnXBD1
	 BVHqQp93CcWviik89nKCR1E1mnx1Xdg7lHswPkKyak4h4EJwnOFx5NawCMYZ6cF1fpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=FOhkTqDW;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9381E606A31A;
	Tue,  1 Dec 2026 23:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9381E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=FOhkTqDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=uCfOU1H3Sb+u5HmQ3cpODRWHDmONLNVFKckc4P3s99w=; 
	b=FOhkTqDW7nwqCj8a06GyRHVgXZJtcmQ6qK/xyZU1ivrMAxH5j7K6R0yB6uv8hehzxultHu/bi9T
	7ILnn0JMR7NkG9Om8j5WekJkTl/SaUBKfB3s7pztOhB1j2Y+4CmU3lxEd4UsG+KfImVUlkKQip6yR
	DJlggr0e9JJ6HIFRcA+Sv0mnnUWzBh7jGuBeOqGTrO6cj06LuiDkfJ8WyVflnsOys7pcImETmHaoA
	/eU1o0s3pETzehDzVz3F/NWB7WSCiBXEXdMM6jBpu9VEhAgdwEbzvsEs6mOQYV9v/Tm+RrZx9yxVC
	gDBCmC2I7W7StO8ISaeD2T8eLOopdCkUaD4w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYX6u-00000004ApC-3UuY;
	Wed, 02 Dec 2026 07:18:09 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 02 Dec 2026 07:18:08 +0800
Date: Wed, 2 Dec 2026 07:18:08 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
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
Message-ID: <aw9VsId34_AQVJr4@gondor.apana.org.au>
References: <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au>
 <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au>
 <auzOjphJ8DWpXwUy@milan>
 <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
 <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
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
In-Reply-To: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>

On Tue, Dec 01, 2026 at 09:01:10AM -0800, Linus Torvalds wrote:
> 
> Bah. I don't love your previous patch, but it's better than this one.
> 
> So I applied the one to just not support kvmalloc in irq context.

Thanks Linus!

So just in case there is any confusion I am withdrawing this patch
to bpf UDP.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
