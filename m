Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326621;
	b=qXGFgvFfai6DFStju+JdvC1DGtNovh1/O2ky3+cSCEd2Jf6pVdQGZ85K5uRlbpatZhHh
	 8HZose4OOIX+0Y0pGHbENOKSpPPFJ7ec6f/O0WtRwaRd28Zwb2TBJduc2HI0peja8WMvf
	 Ot7BDyfcMGrPySxV+kOeIxkN2y0we/FzXLLfkiew/2pfig9TbO8Q9xBrcFysjeARpIqvy
	 qtLF/Kx6XAyPDSdwgw/Kh9qdFeyHDYY49/Gy/77HYU1wOk/KtpmmXKxn/Pzw7BcAZfL9k
	 vELJU9wrbSHwwHhflInCfR6/NU4dM7krlsq7f7jHs3WxkkcReDCfMZfHSNyYeWzdHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326621;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jLMWOlaTWn48PeDz+fLHEvdE4q6wHP+yYmAZkK+gV/w=;
	b=QazEW06yPBxDGYD1LLcEG2Qbbg1ON9nBwYHGlItCl8QKp2mwUgm2OD/ihRtQn169Q3k9
	 uMba8Y+7QP2z+Z7tGToSNWaMVz2cgjI4mUa/8wk+htZqKvA+5JwdZchF1iycKjvLuaEFM
	 q1Ubma1OEiB1WnkLj8RGrYNhaV4MQfkSwOO6zn9mSV6SfzszrR88CoRjWXs2spKWfqxzQ
	 4ySA+ZIJP+2bdkXh0ZRdM8iM0HqBQRugIaFzuFXP8uBoZBVWczhchagoBScqb51dGqgVK
	 RNztuh5HOOjEwW9pdgBHbhj4v0IbS9opcFaZSZY6oooI+w6c83hNDdLCXQkClCBYHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BF36haVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3598360A261A;
	Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BF36haVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD6D1F000CE;
	Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796326620;
	bh=jLMWOlaTWn48PeDz+fLHEvdE4q6wHP+yYmAZkK+gV/w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BF36haVOnqbVrtt5iIX9FIR1s77WgdCNJbLhlcKwfwKlOAo+Ax8Q05aj9/P7LJadY
	 BjbflPPljg42LBgTK+CCOsRt36iMlR9hzbS4TztdnZ40OVTbvHX0UW8OexHZmcKHAH
	 Q+ltJio9qzwabo8gLPrjrbbLZbDA3cbsI5QNRNO4=
Date: Thu, 3 Dec 2026 11:36:59 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Mimi Zohar <zohar@us.ibm.com>, Dan Carpenter <dan@pereq.eu>, Herbert Xu
 <herbert@gondor.apana.org.au>, Nicolai Stange <nicstange@gmail.com>,
 Karthik Bhargavan <karthik@pereq.eu>, =?ISO-8859-1?Q?Cl=E9ment?= Blaudeau
 <clement@cryspen.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>, "linux-crypto@vger.kernel.org"
 <linux-crypto@vger.kernel.org>, "linux-integrity@vger.kernel.org"
 <linux-integrity@vger.kernel.org>, Roberto Sassu
 <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Message-Id: <20261203113659.a6384cb3f8c412a754d9ab57@linux-foundation.org>
In-Reply-To: <20261203184528.GD2267@sol>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
	<20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
	<axEJzXaPNmEYtgSG@stanley.mountain>
	<20261203064437.GA69004@sol>
	<dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
	<20261203184528.GD2267@sol>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 10:45:28 -0800 Eric Biggers <ebiggers@kernel.org> wrote:

> > Eric, that sounds fine. At some point, the original IMA v1 signature format
> > should be deprecated and removed. It played an important role at the time, but
> > was replaced relatively quickly with sigv2 to support other hash algorithms.
> > 
> > Would you be willing to review Dan's fixes?
> > 
> 
> For the series:
> 
> Reviewed-by: Eric Biggers <ebiggers@kernel.org>

Thanks.  I'll grab this series as presumably any new arrangements will
take a bit of setup.

As usual, if someone else merges this material I'll drop the mm.git
copy.
