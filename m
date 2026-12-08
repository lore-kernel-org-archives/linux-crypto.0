Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763307;
	b=H4fYqIUDIQUN86rqnsjFF252/8zxeeSuy/1ZA4yfZmiFZREUhz73KGrLCsC7drrFdZ95
	 +bm1eFCil1L/k6FKoFsvVjLdfINTs7IiqwBvH4raX1mOqIspH+utO4Lg52bGUBlAQTjjP
	 ETLxlhUhzmnLQ7+pdJRlvboi6noDEc6LETCNJLTaMBgK/hCmJ48sNachU2CPrzOCWEeNl
	 VusYjEQmFVpCKjrvUcS+wW1fzH6NSF51fh10/VDmf11NvR6aZAiy5VhUGU0+xwnGeTYSF
	 /4VgQkxDBl11tbmiwrrBUiHs+f0wrD2dBwYXMbcOCtaAnY94bHEK0wEFe3ZAr2L52Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763307;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cCXY7hGej2WAcXQsDDBO0d7qm/e/CruD55t9Z4dxsSU=;
	b=kBtuXxFUE2et6yeW64cZEcA0DOsyh0QtIyNjcTguqO6zYvEekUlP606ZFgPCvBtYIWTj
	 IwPnX2nB8qofdwaNTN8Fac7nDtGDY8kZENnkT9bhQGNtgJZuyUS7eDNHoDfIvpuOwVlBM
	 WXPQVHHlKEyocq4cHDTVWsAAjlM7B1Eu/EkkMPA5PtHNSV60eBKHpIIN7ugq/7mSMGdw/
	 APigc2bFA1mbQs6ADcJCCM4nAT0ZCUgMRU6NX4JSrzhjMVT6UL5ICRp7TAifjexfonDfr
	 5IQ6YjMSLkYutqLJGS2w9HzyV3DfYyPdUvn7geV5gggCs3oA43ZxLSrxnJYuqSqlyjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pZ7bAhir;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81910606A32D;
	Tue,  8 Dec 2026 20:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81910606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pZ7bAhir
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796763302; x=1828299302;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cCXY7hGej2WAcXQsDDBO0d7qm/e/CruD55t9Z4dxsSU=;
  b=pZ7bAhirxUbRlFGOMvBQdsv1+6CJkeaLlE5ue4OEdtBelBPpKzt1Vh8r
   vLyUjr9gZHk7ISkk9CsIT9ca5OexHhWEtf1UPADj7UR2PACRJqP3I7jaS
   c34ZgQUbDpDedEWxDJM8RzpVOc/9L5oyTBXOzNgmE7WtOTxExGmz20+Wc
   OcpPgwYCheTfQPGmOd4pAmtGBv96DsXmSgMGlAva2js5EMEhKgysF6AVt
   gFfU8pXNBpGZ/z4sLsx2K3dImeLPoEnv3DkoMIIxzGJOTJKP3grQKxvFS
   bnroi9WZ6N1Wo6MQQFv5DChccTLtnTx8gfBZX7BDZDZTde2iWIAljVIHq
   Q==;
X-CSE-ConnectionGUID: rrfH3R2qRMWdhec+IcOpPg==
X-CSE-MsgGUID: BPnEM9wEQ7CeNUhnjp8+IA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36079305"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:54:59 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:25657]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 0ea97102-115b-4d74-985e-7922d7716ac0; Tue, 8 Dec 2026 20:54:59 +0000 (UTC)
X-Farcaster-Flow-ID: 0ea97102-115b-4d74-985e-7922d7716ac0
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 20:54:59 +0000
Received: from dev-dsk-lravich-1b-7405803b.eu-west-1.amazon.com (10.13.225.95)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 20:54:57 +0000
From: Leonid Ravich <lravich@amazon.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
CC: Christoph Hellwig <hch@infradead.org>, <linux-crypto@vger.kernel.org>,
	<dm-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<davem@davemloft.net>, <ebiggers@kernel.org>, <agk@redhat.com>,
	<snitzer@kernel.org>, <mpatocka@redhat.com>, <bmarzins@redhat.com>
Subject: Re: [PATCH v6 0/6] crypto: skcipher - multi-data-unit request splitting
Date: Tue, 8 Dec 2026 20:54:49 +0000
Message-ID: <20261208205452.15733-1-lravich@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261004095140.24161-1-lravich@amazon.com>
References: <20260924075846.28203-1-lravich@amazon.com> <ar9hjvFGLUKv3lEM@gondor.apana.org.au> <20261004095140.24161-1-lravich@amazon.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Herbert,

Gentle ping on the question below, since v7 depends on it.

On Sun, Oct 04, 2026 at 09:51:39AM +0000, Leonid Ravich wrote:
> So the question for you is about scope rather than correctness: do
> you want the interface to be "one IV per unit, ivsize * nunits bytes
> at req->iv" so that it covers those modes too?  If so, v7 will do it
> that way, with the single-unit fallback when the allocation fails.
> If plain64 and essiv are enough for now, I would keep the counter
> form from v6.

If you would rather I just go ahead with the IV array, say so and I
will post v7 on that basis.

Thanks,
Leonid
