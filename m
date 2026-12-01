Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.20.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116244;
	b=Qa92l8kynhbFxPRozqVsqi1askwNEXH1GzW155BdGRCQuvU5Tmsv+tRG5LJUOXY0p2+d
	 saFI4F7mPkGIrzxf2/nDk9sNki+dLqKxxnBa9yzu46tbOqNGae0BSxLRBHEyAnQzyE46o
	 tJi7Q2/4XB6Y+AOhadIN62cBBwvBRzCNCecH2S0SWcpiyUuXJ1dGcHoy80t5emWQ+TMGX
	 IarfZaKrGcGumMmlyPgiEj9jMrZ/kvtpevAH6RLHGwjiZyeMOVr1SP6pvMo7H1YyJWme4
	 Wer2JgDCpD5zs5UZXRLECVzy0YU82R6dYmzDDBKLM5n3peZiqMGMIoRnxelaiVXocAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116244;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=XmFje8/Z8TmkrFcOjZrch7JAqlE7+Lt3hhRMcjFYRG0=;
	b=LCH5D5D4d6/vSKEZ1JiCKmSlQ8vpeLAOTKRizOEF3+391w+k1eAdzC6DJxZvhk9Bpvyi
	 U3u9JcSXS2WuAwxVPBKlSJaY7s2628z9KKIoKOsR55lL6VC8iG9Va2A1y1WuUIbUVSnYh
	 ndrVP6Tmgo6y0s0YPE3Bg+tqYsv9A3rwbBTfhYgVZOkVx9Mw0D7A7kvaLJE5Gh3RsDfp7
	 OsBqD2JqoGzZjXTSHFcw2HP9F4vij33y+nMPjFrtBhLgkvpOl2Z7O3q9PtLkTOyiB86wU
	 i0irbhOCUJGWeA5EbjLBZzFKgCeEniokaRNY6RUPvgJ8JzxYiIck6GG63qSVt3D7SEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.20.220
Received: from prod-dose-smtp-3.daouoffice.com (prod-dose-smtp-3.daouoffice.com [35.216.20.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205E3606A33B;
	Tue,  1 Dec 2026 09:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205E3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-3.daouoffice.com ([10.37.10.10]) 
          with ESMTP id 1796116156.514813.139989417338432.prod-dose-smtp-3
          for <>; 
          Tue, 01 Dec 2026 18:09:16 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: ebiggers@kernel.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	andrew+netdev@lunn.ch,
	csh0052@gmail.com,
	oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Tue,  1 Dec 2026 09:09:16 +0000
Message-ID: <20261201090916.52414-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201065711.GC7060@sol>
References: <20261201065711.GC7060@sol>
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
X-TERRACE-SPAMMARK: NO       (SR:9.56)                     
  (by Terrace)                                                   
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796116156.514813.139989417338432.prod-dose-smtp-3
X-TERRACE-CLASSID: Terrace Spam system                                      

Hi Eric,

I agree that AES has much broader support. I am not claiming
any performance or cryptographic advantage of ARIA over AES.

The motivation is to support cryptographic algorithm
requirements in VPN products developed for the Korean market.

Similar to Camellia and SM4, which are already supported by
XFRM, ARIA is a nationally standardized block cipher with
existing implementations in the Linux crypto API.

The benefit is not to replace AES, but to allow users with
specific algorithm requirements to use the existing ARIA
implementations through XFRM without maintaining local
kernel patches for each kernel version.

I believe this is a useful addition for environments where
ARIA support is needed.

Thanks,
Hong In-su


