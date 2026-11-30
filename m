Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.61.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020153;
	b=fRZtTUujTuKKpgjcA7oj89F888oZ0DysDrMcvb8WHl2BNMmop7kMTp53/lIW4Eb86s5C
	 ZTUmfHLREtQMe9PEpBlcDjSo9aD9c8nujBXcRTDH/XzqGZOmiV5DqxZn5fZ4NLUzlO5Xz
	 TIeGQoAZdY6P2IN4IfecUcVO/Chao2WotaR5hHxKUcPvoh4RaFdqcG8zxvFSzaLH0ppqy
	 yIZNYE2Z0gc4skgVL5GXDkQl504xj4gYX7hJdlWp2MOICg/xPLQhCOIBSs5OOxUXZz0uX
	 LdI6vpdi7B9+re6gOPv+ds07hh8b5kmVK4YN+l+YUsO25DpzopUjEgDApskoAy+uOvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020153;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=ldhpjrtx3U0xAWu+GOyDAC/UJnfMbMu0qTjbnjMH/IA=;
	b=CQLUnqMD9cCt3l397yPmjc/MiF9h+DncpE1XSDY3mouQFDgKf7D23tJclUOoZDg9LFf6
	 ib3Mvr65xxUgj2561cyFpPAOCxVqBgp4lwMM/XWU/Ex+7zk1yiWxASWqOrBdFvd/SV5Tz
	 IEw6Pc3jMHqamkuqKru8z9uCjG/C70OGA7nf+2YEG0VFByoKlVTHFbgG/DT9BEFyrISn4
	 1NQ1GOHcvxEHqsgwMo2gBn0nwNmzM8Xk7w9XrVfaGkrS7KnBMnp3ysnZnfdm0xZC/5Dqm
	 M95ufZ+WJUA1nLoscIoW35uHm0vK77Iy20QcFq37otWSv4XVQ712Ne8DKUxX0F/Xulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.61.236
Received: from prod-dose-smtp-1.daouoffice.com (prod-dose-smtp-1.daouoffice.com [35.216.61.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6CE606A325;
	Mon, 30 Nov 2026 06:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-1.daouoffice.com ([10.37.10.8]) 
          with ESMTP id 1796020043.365186.139660747404864.prod-dose-smtp-1
          for <>; 
          Mon, 30 Nov 2026 15:27:22 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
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
Subject: [PATCH ipsec-next v4 1/4] nfp: reject unsupported IPsec encryption algorithms
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Mon, 30 Nov 2026 06:27:19 +0000
Message-ID: <20261130062722.7504-2-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130062722.7504-1-his1415@pribit.com>
References: <20261130062722.7504-1-his1415@pribit.com>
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
X-TERRACE-SPAMMARK: NO       (SR:9.36)                     
  (by Terrace)                                                   
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796020043.365186.139660747404864.prod-dose-smtp-1
X-TERRACE-CLASSID: Terrace Spam system                                      

The NFP IPsec offload driver uses SADB_EALG_NONE to identify
ChaCha20-Poly1305 by its algorithm name. Other algorithms without
a SADB algorithm ID fall through to the NULL cipher case.

Reject unrecognized encryption algorithms when an AEAD or encryption
algorithm is present, while preserving the existing handling of AH
and ChaCha20-Poly1305.

Return -EOPNOTSUPP to allow fallback to software crypto.

Compile-tested only.

Signed-off-by: Hong In-su <his1415@pribit.com>
---
 drivers/net/ethernet/netronome/nfp/crypto/ipsec.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/netronome/nfp/crypto/ipsec.c b/drivers/net/ethernet/netronome/nfp/crypto/ipsec.c
index 960d7513aa8d..5d861e5c4665 100644
--- a/drivers/net/ethernet/netronome/nfp/crypto/ipsec.c
+++ b/drivers/net/ethernet/netronome/nfp/crypto/ipsec.c
@@ -405,6 +405,11 @@ static int nfp_net_xfrm_add_state(struct net_device *dev,
 			cfg->ctrl_word.cipher = NFP_IPSEC_CIPHER_CHACHA20;
 			break;
 		}
+		if (x->aead || x->ealg) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Unsupported encryption algorithm for offload");
+			return -EOPNOTSUPP;
+		}
 		fallthrough;
 	case SADB_EALG_NULL:
 		cfg->ctrl_word.cimode = NFP_IPSEC_CIMODE_CBC;
-- 
2.43.0



