Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992069;
	b=CgRJPB1sjofHHeACqVoKacdC9ZBWMcyZi6k4vyFcmWRkhQmbVeLD/vPFflai6m9SNIDL
	 OSR+9YqTFD1j0TeYVkygo9NQ9k1JrZmD1lmFEasNb1+MNVMtDjalNM6DEgdzCuOOqzQVW
	 TSW9zmTKImp81sT/tPLw8PZFH4t2ENUMsuA5/ZzkHCpN7pVJUUqQkvuFFAKExce3cKlTf
	 AW8JKao37JKCQdVZ4DNRR7oJjdbp02hojZkXBq6zU5C6THhud4KFU5TQpiTCos7skXGb6
	 n1jpdsgtjJxj+sE9sAW4vzEoRGvgUuzgAOMn/AC9i1zb8zdqrGgRZKzxZt/Qky9/ShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992069;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1apT/93/mdJM8OIFTN2bO/4pyAVhVMN73rFMk6h30F4=;
	b=mVMT4J4BCmdeK8ZZGAtluarLkAcnq4BxApvXZA1hse5vnUfEV+W3d72E/eifbjDQ/nhF
	 3zjUVccgcIu1ZCLPVe3WQCe16ixsgRbGMp5BmZdgZS/WUoSssT8BJE0Ag/rI6ycf8Hjfr
	 VDQTJLh6dI5ihKxatt+vGwitUK4wPJNSeq5HwuYG1YEINmG1wXNeEkU9FVglkzRisYTdh
	 f4V+kfD2WmleUtiY05ahF4/aRn4REHg/osu7GfpfmY7i03l4cqxx+g6I50eZvxQTj4l53
	 sf4x/yJNvwpVZAWUN87fZjacPPyIA+XhHhB3Y+T3fGCkh8OnoLV0DNNtx5MUsYLMilQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ZPGQok+k;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50100606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50100606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ZPGQok+k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=1apT/93/mdJM8OIFTN2bO/4pyAVhVMN73rFMk6h30F4=; 
	b=ZPGQok+khVeYpFzGxWL+4+Zi+mZbr9KISVDoYRlnJqXFDIsHAMWZaHlwrc77XexOuCVpKacIyUn
	U4U8NXmrKAYtqP21/jk9AXMg3m12upS2Dmy52o9YOz138t47NYx1VyXAaybDKFrdf7I7ONOWEqbvC
	3oAFqGU7cPIgF7Xc5LsHXznsbJk2PXOfS/hblek1Wz2P26WqzPBEYibK7GrqSYdU6ynF1EcAmzhPI
	GErH74pWZnIIYWYh6PRXaqzhko8oJgERgH9zrshXkn2qrGaT8/KU/fjsjYSeOYFO/5PqY5akQdmrX
	q0WL8vyrQ8cDMoSsnGAE2wPmBGYwplmpugpw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbziy-0000000830z-3GeE;
	Fri, 11 Dec 2026 20:27:45 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:27:44 +0800
Date: Fri, 11 Dec 2026 20:27:44 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wanhui Fu <fuwh1120@163.com>
Cc: giovanni.cabiddu@intel.com, davem@davemloft.net, ahsan.atta@intel.com,
	tadeusz.struk@intel.com, qat-linux@intel.com,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: qat - fix error handling in adf_devmgr_add_dev()
Message-ID: <axvsQHGpz5w0BfWs@gondor.apana.org.au>
References: <20261204082905.1607915-1-fuwh1120@163.com>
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
In-Reply-To: <20261204082905.1607915-1-fuwh1120@163.com>

On Fri, Dec 04, 2026 at 04:29:05PM +0800, Wanhui Fu wrote:
> The PF and guest VF path adds the device to accel_table before
> allocating its ID map. If either allocation fails, the caller may
> free the device while it is still linked in the table. A VF map
> allocation failure also leaves the allocated ID reserved and
> num_devices incremented.
> 
> Allocate the VF map before reserving an accelerator ID. Free the
> map if ID allocation fails. Increment num_devices and add the
> device to accel_table only after both steps succeed.
> 
> Found by a self-developed static analysis tool and compile-
> test passed.
> 
> Fixes: ed8ccaef52fa ("crypto: qat - Add support for SRIOV")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
