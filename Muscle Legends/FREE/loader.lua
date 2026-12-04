--[[
    Yui Hub Free | Lite Edition (Universal ML & Copies)
- 5 Core Tabs: Strength, Rebirth (7.00s Pace = 6s + 1s Delay), Punch, Boss & Settings
- Clean Flat UI: No RGB effects, no background image base64, no Misc, no Perf Stats, no Reward, no Visual
- Dual-Instance Isolated: Runs independently alongside OG Yui Hub (separate Env.YuiHubFree key, UI offset & FREE badge)
- Neural AI Scanner v5 (Staff & Anti-Cheat Trap Audit)
]]

----------------------------------------------------------------
-- Local Yui avatar asset installer
-- Writes the bundled JPG into the executor workspace when writefile is available.
-- No network request or upload is performed.
----------------------------------------------------------------
local YUI_AVATAR_FILE = "yui_avatar.jpg"
local YUI_AVATAR_BASE64 = [[/9j/4AAQSkZJRgABAQEAYABgAAD/2wBDAAQDAwQDAwQEAwQFBAQFBgoHBgYGBg0JCggKDw0QEA8NDw4RExgUERIXEg4PFRwVFxkZGxsbEBQdHx0aHxgaGxr/2wBDAQQFBQYFBgwHBwwaEQ8RGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhr/wAARCACAAIADASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD4BoopQM00AoFOpAK09E8P6j4hvorLR7SW8upThI4lyT/9b3rSEJVJKMVdstRcnaK1Mwn0oWNnOEUsfQDNe6aJ8AYNK0STxD8WfEll4O0qOcwx28n768umUZIhhU5Ycj5un1rivGeo+D5bmytvBmn6lp2mWxP2ie9ul8+8BIwdiqQnQ469eeldM8M6SftXZrp1KlT5NJaM47RdHl13UodPtZ7aC4nJWI3MwiQtjhS7cAnoMkDPeuw8F/DC81Tx/omgeMY7jw/p1zrcGlX13PC2IJHwfLyAfnZfu9uQemTXIXBtJ5WXTLKUr6Elz/n8BXqvgP4seKPDd1pc/hzRNHudbtgFa41IRuZ3XKxOVZl/eIpID5yO2KzjGlKDu7Nfj5ev9eqSi4vXU5z4gfDG40T4h+IdA8HR3Wu6ZZa5JpVpcxQsS8oJIgOQMyKAQccEqSOK4rV9Kl0W+lsbuSF7mE7ZlhlEgjfupYcEjocEjPevW/Gfxc8S61Lft4h0fRP7caE+Xc6cyb7ZiAskzBWbdKyDBYtuHU14/E1owxOJUP8AeXDf4Vk1HoyCAxMACQQD0460zFdXZ3kws0tbO+t7u3Qk/ZrtAV/DIyv6fWmzaRp96rhWOi6gql/s902YZR6xy9unRsg/3q6Pq8Jpezlr2en3PZ/g/I19mpL3XqctRTnXaabXG1YxCkpaSkAtOFNrX8O+H7vxJqK2tmjFVG+aQDiNPU/yHvVRTeiGS+G/DGp+J7mSLSLUz+Uu+ViwRUHux4Fe46n480D4U6Mmh+A7dZNZliX7dey4Z9+MkMR0APRR9TXmCxJ4KvWe9ea0muJmSJEG5oIAdpl2kgFiOma5jV9Tl1a63xwGK1iysMa5fapOclurMTyWPUnsMAfQ4XG08vw7dJfvX1etl5K2j9b+nbvo4hYen+7XvPr29DqDoHjv4h3ovY9L1jV5JBhLg277AvYKxAVV+hAqPSvBum2GtrZ+MruXzVkCNZabJHLKzdw02THGB3Pzkf3aoeKr++uH06ea6nkt7iwgZEaRii7F8tgBnAwYzUOng2mjX2osdrMBa2/++4+Yj6Jn/voVwy5J1W5Xk922/n+PqYS5XJ31ZL4q1qDU9UuY9As10nRYjss7OJydsY6M7Hl3bqzHucDAAA51kESFjgk8AVoTWjQIszMP3gBVMc7SPvfTIIHrVMoZ7lIlxx6+tcM7tmD1GWiSpKjxZV1O4MDjHvXQxf8ACP6pCV1Xz9Lv1P8Ax8WsIeKZfUx5G1h/s8Edgeuj4dtNPjstUj1y7jto5AgQlN7mQZI2j1we1Y97oc8TQqscpWcM8BaMqxx1+XrnI6VUY8qva40jIv8AT2sZN0U8dzAT8k0RP4ZB5U+xrrfAXxO1PwRrlpqUCWt29vuXZeWyzxyIw2ukinqrLkEjDc9e1Zek2v2mCeG6VraRY3aNpEIBUcspz1Hf2IzXNyIUYgjGD09KudOVGMakdn+hTi4pSXU+gfGngvwV8UNFufFXwajXR9ctI/O13wgZN4jB5M9i3/LSLnmP7y+g4FfP7RsoJx8oOM1a0jVbvRNRgvtMuJLW6hbdHLEcMp/r6EdxXT6jYya3e2moWVjGLueT/SrJ2Eas55LKCRhWH5Go5Y1INrddP8ibJo4uitjW/D13o0gkmt5Y7SV2WGR8EEqfmXcOCyk4OP61j1ztNbkBXvfwP1e10fTfEtprNtbW1jY6a2o3k4TM8shZBEhY9FVS2FHVpOc8Y8HhCmVd/wB0HLfQda6PRtXuILDV94SRL54jKHbCyFWJRD6ru+Yj/pmBWlOXLJMCbULbUvGOq3WrXjw2UVxISrTuQqqOiqACxAHfFVrzw/c2ERFjqMF6m7LLA7oen91guePSqN5cu4lMiW7NkJvVskjqTnPtUGWklbCx5KjHPcD61qnHtr3NPdtsdRbWw17wY0a83+jXO5F7yQTEAgepEgH/AH2al8m1huLbS5D5Fxp5KyPIqyIX6uQpIBYHgZODtH47nh+Y+C/Cra89tHLrOrnyNK3ruWCONwZLgju24BE9wx7CuFufMuZJ57qQksxeaRjkkk5/MmvTr8tOlC699pX9Onztb7r9TonaMVfcuX2sK+mrA0SGQszPcEkyXB3ZBckkcAAADAAz1JrHtY5IR9qmikYPny/kOGbvz04pbeyutXkkNqqlYl3HdIqBVyBnkj1FexfCXWbTQfEWm6D4msv7Y8MeIV+y3EAOS0hO1ZowRlCjEYPBOD2bB4qNH20lzaLozKEOd66HKfD6103VJ5ItRiikvy3mQM/XGOVA/I16iuhpcXi3dypaSJdsRY5xzkn6k4/L3ryLw8mmXPitreZjaxOzLbyBv9W+fkyfTIwfXNe6wzQ21ojXMqxDb82+QYBHUDPatKatePYOZpcp598R9NZrWyu0EgNlJlmABUK2AeD16D868r8Q2kUF6TDEIiFHmQgnAI4JU/3Tw3qM96941/XdEXTZzfyiW1IKsQvDH0X1P0ryrxpZ2J+w6vBdZtrqOARQqmW+SPEilumQcDnsQea66tJSwspdU19z6/kvma8t6TfVWOIF2I1H2aLyZM58wNk49B6fWpdMuEjvA92vnRsT5obksp+9+Pf8KvadoKXds1zdXEdrGT+7VnAaQfNnbn0K4+pHvhLvT7O0nb7JLLL5bfK++Pa2O/XOK8pQnBqb/r5HOk1ZkWsW8ulzS6c8hlt1YSwHORhhwR9RjP0rJrpfOXU7Q2pj+eOEpESQx+U7lGR6DK/jXNGrxUIKXPT+F7eXl8h1Ek7x2LFnby3dxHBbf6yZljUepY4rYu9OksV+yzvAvkzMH3S4yygDOBzjO7H41Fotrq9rZ3PiPRwVh0i4gEswAPlvJv8ALOD1GYyPy9a6TxTqGo29hod3rOg6ajajbS3EM89vie6QzP8AvmAI+UkkKcDIX0xSh7D2Ot+e/wArf53EuTl13Obk0aJdMlu11LTWMbJi1WZzM+70Xbjjvz+daXhLQE1nVFF46WthCvmXVw7YEcY6/iegHrWPbxQTjBeKN8c+YCM/Q9KvXFsTataLcRhjIHCI4KucY5wcZ9Px9a6MNGMJqpKPMl0vv5F00k+Zq57f4j8ZaBe6Jb6f4at7f+0XiSxtHYBjDEOMgfwnk/nk14l4wNlZ3MWmaRdJe29uuZbhPuzSn7xHqB0FZQS4sXY4MblWQgjHBGD+hqFIkfhgwHtzXZmOaTzDScFF7adF/wAHr6JG1fEyr/ErEun3YtJFYlkKsGSROqN9O/uK6fRPFg8O6hJrsEzalrMUbraO8exLaRwR52P4nXJIGMbsMScYNHSvCMutIFs9Ss7d2+4l5J5AY+gY8fmaoa1oV74dc2ur2ctrcMRsZwCjjuVYZDDpyCa4lCtSp87j7vf/AIbS/qZqNSMOa2ncj06N3m89QGKjeyseqgjI/I16hfaUml2pvpXMlsiM5JB3LjqpB6HtXl+n3hgiKrGhdsoHyQQGBB9j19K7fxR4lF14KtUjb9/esFmU9V2/eP4lR+tY0pKKbZnF2OJvdWutZuvPu3ysfKRg/Ki+gH+c110jQ2OmSaHqUSmG+0yG9glPBguFLEOPYx7lI7gg9QK4e1cROJcZVQM+/Iz+ma9A13wlqF3pltr1qyz6bDZiJ3DAtGQuET33BlA/H0ruw1GpWoVKkVdq1/R9TelCU4Skldr8jj1ujDDBG0MUpS3kidJRkDMhOfqOx7GqNxaQmRmglihj7I8pZh+O0fyqz5EuSdrsdu35VJye/Q1HK4TIazRv9pw4J/8AHq4ZRbXvGLV9zqPhZ4et/EfjSx0e5ujELpX8uSHB/eKpdFOexKYPsa4u6RVkIVShBIZc5wQa7DwNNq2mNf8AiDw/p8UsmiCK5kuApdrUbiok2Z5XcQrEggbh0zXO6npOoQadYaxfRBLXVmma2cf8tCj4c49Nxx+Bqqk4fV4wW93+hUpR9kkt7v8AQ9E+Fl02naDruna3ZyPonim3aKCRU3+dPakSGJfR8OCPqvrS/HmLVpPG1kPEDRnVX0q3Mllb4aOwRgxitlI6lU2lj3Zmxxitr4N+KLe08D6voviLTw+jjV4L6y1QpuWwvwpChiOUDhQMnAO1h9H/ABJW08M6J4fuLi3XVvFWqaW91rN+8jb7e4knJH3eBiPMYz0CnGKmEVKCTen9f0jBK71PHG027UB2tJ1UgYYxMB+eKGtpISgkGNwyOe1eufCKx+GnjTV7Tw3440/V9N1G8by7O/s9ZxFJJ2jeN4ztLdFIbGcAjnNXP2kfhJZ/BrxdpCeG7S+k8L6lZLPY3l7dCdp5BxKjYRQhRiBtweCDnnAiPKtWUmrnOav4HurbwTo1/fMvnXTNL5ssqosMOAEU55JPLd8DArgLy5sbRxDp7NdhfvSsCqufYdcV6x8Ifg1rnxi1qPWfEU8lv4PtXL6jql3P5K+Wv30hJ43Ad/uL39Dj/F5fhNo97JpXwig1vVTC22bWdQvlMTkHlYYljUlf9tjz2GOT243EUqrvShyqyV27t2/z67+tjWrUjN+6rHmk+qXk+MyGNB0VBgCrdn4h1O1t2g80XNixy9tMnmQk+u08A+4wfes6MiYbcZckBRXoPjn4dRfD/RNCvZfFWi6lrOqRebLpWlzi6NnH286VSY9x6bQSevpk+fCU07pmUW07pnDTCEvE9vEYA752b9wH0PXH1/M1Yurs3CjIARch1XoM87h75r1Pwl4C8J3ngaTxR4vn1ayEME0vk2kkQ85VbagTch2lnO3nPTNeQtKk1zMtnC0aSSfuY929hzwM9z26c1118PPDqLn9pXXp3NJwcLN9S1bwqLGXdgsWVIgP4iTkn8hXo3ws1bUJtVh0i0lg2XumXMbQXSCSCVkDOiup65K7M9fmrR+LXwt0z4R+D/Ddlql+L/xtrLNdXUcTkQaZbKABCB1eRmPLHgeXgDqT5fp2qf2ZJ9pjzHIqhYgDggD39zya6cNX+rVUnpbR997/APANac3Smr6FzWb/AEu8uHmsLN9KhlGTDC5fyW7j5j8y59wfXPfAhP8Ap0AkcPH5q5YngjPvXf8Aw+8I6Z4s1bUNS8QXZt9D05xLcpGdrTBix2h+iDCnJ6+gycjm9YS78Xa5qF/pWli1tZHJtrS2iISCEcIgHoFAyTknqSSSaxq0a8+Woo35m7W6230XS/8AwDOUZys7bnY/BC41EeKNZbw95c16+lTt/Z0pAj1CDcDLbk9mKZK+6gHgmj4t37alpXh/T9Jtj/YfhW0jsDcbNoFxPmUxt6vhST7hs1D8M9GuZBrlxo0/2LxHpdpHe2Eu7DB0Lb1+jKdmOhyM1vfGzxNZ3nhbQNG8L2e3Q0vrq9uNRC7V1G+fb5jLnlwgO3d05wOlc84SjT94xaa3OG+GHjK+8J63Nb2tvb39lq8P2O9srlgI50PQZb5QwPQnjnHevRdZubK50Dxss9vdwz6m2n21vFfKUks3jcYQg9iSTkZBBPJwa8D6V6zoeu6v4/0uTT72Wxvbi1RDsf8Acz7EI2yK2CrkHrnBOTnOc0sPJP3ZfIcbPc8yvIbjTbySGQPBcW8hU4OCjqcdfUEV9hn4gXvxP+B2l33xStNPudEsLnzA0yFJp5oBhpoypBIcEhxwCdw44rxk/DXVPij4/wBP0bwzbn+17wL9rLLiONAPmuWPQIF6n1AHU16H8dvGXgbwZ4Xi+HngR7TxFeWttHaS6ggWSC3VeWCt0eRmySRkKT1J6bug6MpN7L+kVKDWpjaT8Wr74qeK9K0e80t4fh9pGJp9EsItq3SJxGkoUgbSxX5AdoGep5rzH4l6lJ8QviPeHw1o/wBisTLHp+l6fbWwjWONMIihVGAScsfdjVH4bfEXWvhprM2o+HzYzNcRGGa3vF3xSrnIyMg5B5BBH869msP2zPiLpCyJYeG/DUM7ceYdJkZlPqMyY965nacLvczsez2tu48Q/DPwFY6HdSW/gmwGr6sz26eZNIEMUAc55XeZXIY8gDjFfHnxR8Uz/FL4o6tqOl26Bb+8FvYQRIqARLiOMADAGQAT7k1q6r8cPiMNP1+LUNSvbW+8VzLPq2pMhiub2JFKJCHwNsK/MNiYHODwMVX+DXiDQPA2vyeK/FekXOuvY28h0vTYz5Uc9wwKiSSQ8KiAk8BiW28cE0nOMmo7IatfU7HUvE3hyy06w0nxraXS2MdtHHbWMAYx7I/lEjMGVnYsCcn5c5wO9W9D1b4U3U8H/CK+Er2XVrR1uVuH80BCrDb8plIPzY6ivJPH3iDWPHWvXfiLVNPis0kCqkNqhENvEBhVHJOPcnkknvV/wf4xfw14b1Ky8O6Y93r9++Zrsxlxa26jA2KOrEsxLHgfLwT09+nmlGeJj7SCdOPVxTlZbK/6bL0R3wxEHU95Ll9Ls9YvPipJb2/i/Xktrq4vb5BZWEsiK6xJGrIG78mWSRsj0Fee/BDT57TxnBrd1Z3EtrpkbycR/KXZSq5zwQMliP8AZp/gX4l+JvD9lBoth4fh1lt+y3E9tK0oLHhAUIyMngH1rW8afHPxfqOlXPhydNB0uAkxXP8AZ4zKy9Gj8wu2AeQduM+uK2qYjB1ZU8TNtuOrjy2vJtt632v5bGrlRly1JNtrpbrvvc2NZ+J0mmaff67baZ5mp61qJuIVnixF5IAWP5VIPESL+LE/Xsvhl+0f4ltLTUr7WdMtbextYvle2tiucAlg29iCMYH1avM9M+POswNEh0jw00aKqIjCSNVAGB0fsKq6h478Q/EfUItHvYLeztMGSWCwiYeaAQVDliSVzjjIHrXVLH4ePK41HJJWUeVJN23bv/M7vTyNliKdPWM29NraP117kXh+8W71KHxBJFPvvZrlHsLCMnzFf/lmFB+6DnOSAABzXKfEfxjeeL9dVruKC1ttPhFnZ2tuwMUEa9hjgkkkkjj04roPEepah4C0uPRbY2NldzRnzI42M06RtyS7cKjH0GSPUcV5dXzeKr86Ub3b1fqeVUnzafeFS265kVmfylUgl/T6epqKivMRgeij4k31p4dbQtD8/S9Gu2C6i0Uh86/x2mlzu2jqIgQg6nceazfEGhxnTbfVbQ7t5Cb40+SUevHCSDGGXoeo5yK5exv3sjKuxJoZk2SxSDKsOx9iOoI6H8RXT+EvFs3hO7kkjt49Z0SbAvNPuvuuvvj7rejj/wCtXpUa0KjcK70fXs+jt/X6PohKMnyzen5HKpNJAw3BZE7qwyGHpUrXyHG2DaPTzWPHpXW+MT4Vv51vfCaXtha3A3eRdLu8t+6Bx97Hr7964yWApzwV/vA5FY1oSoycFJNeWpM4um+W9zorVEmsG33ljd2LKWS2vLoxywP/ALPf8uGGMjI4uaDbWOo+O7OLxDdQ2+mmWQ+bMV8pUCsYhz8u3hQB07VxpjIUNlcH/aGfyrZsdJ1C6kt7KB7FzLerZxiS4iIEjdOSeE/2vu571hTmo1FKSvZ7d/Izi7STaNbxZaWeleLFXw3exXcTW8LvJb7NgcoPMUhPkx97IHHXjFMnZYdJ8iG807TrFh5lwtpcGW4um/hVvQDsvCjknJxVLVtK1PTLi+0u6fTka1vvsU3kTw/NICejA5Mfyn5vu9MnpXPhD6j86dSanUclG1+gSalJtKxrWmpW0JcOrbWQrlYQXH0Ytwe2cHqeKpxrPf3AitYuWPyRoOAPqe3qTXTeDvhxr/je6SDQNOludxAMgGEX6seBXp1nbyfADxZJb/2Noni/XVtIXs5jP5lvYXbN1nQ4DMvZW2gHDV1/Vq7pKpJWibulV9nztaF7w/8AB/SvhX4Xh8b/ABjxJqeoJ/xS/hpQfOvHPS5mXgrCvUDgtjtxnzG+8baQLW4a0027m1ScsWnluTDGGPVikRBYjoATtAwMHu34n+KNY1rxhrFzr+ut4j1WSQx3WqGTcJccFIscLEDkALwQB0BxXBE5rCcnBciMnpoDMWJLEkk5JJ60lFFc+xGwUUUVAgp8UzwOHiYow6EGmUU7gatjr13YzM8boyuuySKSNWjdeu0oRjFap1HQLtfP+y3GkXyfMhtiJoGYcjKOdyjP+0w9q5WjJrphiJxjyPVdn+nb5GsajSs9UdEl/LrUuJ9O0+eRss8iQ+QQB1J8vA/Sr9t4NuNQkEdtYqsjHAUXmMnpgZX1469c+hxyAdl+6xH0NL5r4wWbH1pRlT+0r/MlOPU9gg/Zz8VS20VyZNGSKRQ4MmpAEKcnJG3P3MPjrtdO7oG4LxHot34N1qfSruTTmvbVlWc2zifypMAlCxyNy5w2OhBGeK57z5P77fnUZYmhyp291A3G2iPRdK+Jeo+G9BbRtL1W8ltWkaRljPkKS3Ubh85Htla47U9budUYfaHAjUkrEg2oueuAO/v196y8mkrarjK1WKhJ6LZGk605pRb0QrMW6mkpM0tcNzG4UUUmaQj/2Q==
]]
local YUI_ORB_FILE = "yui_status_orb.jpg"
local YUI_ORB_BASE64 = [[
/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAQDAwQDAwQEBAQFBQQFBwsHBwYGBw4KCggLEA4RERAOEA8SFBoWEhMYEw8QFh8X
GBsbHR0dERYgIh8cIhocHRz/2wBDAQUFBQcGBw0HBw0cEhASHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwc
HBwcHBwcHBwcHBwcHBz/wAARCACAAIADASIAAhEBAxEB/8QAHQAAAAcBAQEAAAAAAAAAAAAAAAIDBAUGBwEICf/EAD8QAAIB
AwIDBAYJAgUEAwAAAAECAwQFEQAGEiExE0FRYQciMnGBkRQjQlJiobHB0TOCFUNTcvAkJWOyc4OS/8QAGgEAAgMBAQAAAAAA
AAAAAAAAAAECAwQFBv/EAC8RAAEDAgQFBAEDBQAAAAAAAAEAAgMRIQQxQVESE6HB8CJhcYGRBbHhFCMy0fH/2gAMAwEAAhED
EQA/APn/AKGhoaEIaGjIjOwVQST3DSmUg6YeTx7hp0QuLTsV4nIRD0Ld/uGjiSCL2Yu1bxc4HyGkSXlbnlmOnC00aDNRMF/A
g4m/gaY9kkVq2Y+yVjHgihdJNLI5yzsT5nSyyxKfqqcP5yEn8hqTtdDerxOILVbZaqdjyjpKTtW+SqTqVCdUKE42+8fnpRKi
VDlXPx560uD0MelmeD6RHsDcskQ7zZpD+RT9tQd52buzbMZbcGy7jRRL1ests1Nj+7CjSpRNVQ1SSDEsEZP3kHCfy5flpMxo
/wDTb+1uR064KGf2Wkpn/H9YnzHMfI6bz0kkADMA0Z5B0OVPx0jVCRIKnBGDrmlBJkcLjiX8xoSRFVDqeJD0I/Q6SEnoaGhp
IQ0ZEaRwqjLE4A0XSwPYpy/qOPkNMISksiQIYYTljykk8fIeX66JT0xmJZmEcS+056D+T5a5TQds54m4YkHE7eA/nS+JblUw
0tJA7cTCOGCNSzMScAYHMsT89PNACJJOh+rpoyifePtN7/D3DVvf0dTWKjjrN11kdl7ZBJDQyqXrplPRhAOaKe5pCue4HVvk
Wg9B8YpoBTV/pKwGqKlwstPt8kf00HNZKofaY5WI8lywJGV114qK6rmqpJpqmtncyS1dQxklkc9WJOefmeerAA27/wAKRHDn
mnhSNDxUtMscPdLWOAT546fIHTpN5X2ih+jU246yCDvio5niT5Lw51FUtkr7iTJwHHUvI2PzOpODaQJxPUlCeQCxk5PxI1Yw
Sn/AdlXYXTFb5XSzB5L1XBvvmWQn/wBtW6w+k7f+3ihsO/7tEAQBDHc5kB8ijnhPu56r1ZtF6cnhkJXOBkAE/DJ0xbbNwIYw
wtLjnwqPW+XfpOilaaEJhwOq06b01RX1jTekfYljv7t7VfTwC13IeYngAVz/APIjZ0nD6MLTvVZan0W3yWvqwpZ9sXgJDcio
6iIj6qqA58k4X/BrJlqJ6UmKReJByMUoyPl3fDGjK/DMk9E0kUqEOFDHiRhzBUjny+Y1VVNL1dCO1miEL01bCxSakkBBVgcE
DPPI71PMeemEUzRE45qwwynoRrUY922/0pRR0O8qpKTdCKEo9zuOcxHJY63HNx0An9tftcY6Ua+2WstdfWUNwpzTXWibhniO
MOOvGpHI5BByORBDDlpuYQOIZIrooeWMDDoSY26Z7vI6T0tTyKjFZM9k/Jsd3mPMaLPC0ErRtgkdCOhHcdVkWqhciUM2T7I5
nXCWlfoSzHkBo/sQ+bn8hp1amFPM9WwB+jLxqD9/ov58/hopohGuSCi4aBPbiP15HfJ3j3L09+daLtrHoy23T7jYqm7L0jf4
QWHO303NXrMffbmsfhhm8NVDYO213duyht9TMYaElp6yo/0qeNS8r58eFTjzI0N9bjk3RuCquJQRRzkCCnX2aenUBYYh4BUC
jV7PQ3m/Q/2tEY5bObrkO5+u9dFDTO9xqeCIMQTy4jlmPezHxOpqkt8NHCHADyk/1X9kY68I7/efhoWWzzsQqJ9a45sQTwAj
OeXl/wAzrQdv7dkt9yh7Wmn+mcAYca8DwAr6ojJ5dqT39EH4uY0YbCvlPpFSVkc4C7jZI2Hbv0leyqXcVKo1RJRCEvUmMY58
OQEByOcjL19k6mLFS2u5Udwqaew9p9AUGU1NS8jKC3CrmOBFUZZgoOSMnn3HU7sG4x2zcdvtVZRVCorxyPRsUKFuMOXnfHEV
wASfaweQ1ru3tzxbTsNPWKtNYTWTNFNSW+gDLKBKSy8coLtHg8uQxzwMEY7cODdQOpcb5KuItkkDS6gK8zz0EYv6Uy24QCcE
BJHkj4j3gFs889PDl56m670fU9uUSzTXKjiaH6QlZG61VJw56maP2c9eYPd1669V/wCJ7e3L9NuNxv1LSCWnkSnjulvidInI
xl2VAwVmILcxn3E6yHdWwN1x3uO7SPBJZa0EtX2odrbpy+FPFgkMDgcjnuGR0EpIGkHibf8AFv4WiXC/08gj4q16dV513RQ1
EckcdcYapJBmGuhIbtF/3LybHzHfjVPqqSWglU5OD6yOp/fW4XPaYgulXNbaOGKnE081VapqlcSwRtyniVcsvI9MZX8S51Td
zbXSmgjNO/HSVS9tTs3h3+4g9R8emM8abClwLhooODozRwVJmCXGnaqjUJVxc50UYDj74H6j4+OLHS3M7rsMduqjm92iMm31
B9qWAZLUzePDzZPD1l6FcVAGWgqjkYkjJBB+RB/TSgke31kVRTsV4SJY2B5jw+XT4awxv4TfLXzdDgTkkp0AKyIMJJzA8D3j
Rmcz0659uHl71P8AB/XT+RUqjVoigLIpqYgO4jmwHwz/APkajaYqJlDH1G9VvcdQIoaJi4XakBTGg+ygz7zz/fSrL2Vtj8Zp
CfgowPzJ0jUnM7+/GlaskQUa8sCIn5s2lumrltNjadl7luIys1yaGzxOOoRz2s5H9sar7n1WLVEtwu6NKPqQxkcfhHPH5Y1P
1oeH0ebfVcCOWrr5jjvYLCv6HUVtZA9TKPtMoC+fMH9tXi5Y3zdXTmgazYDrfurrtivkpb/9IdGcUzhuyjwO1kYgKnMfeIP9
g1qHo429cNz7vo0tz1C1SO8VA0sgfGcs8zdASpJbHeWUdx1Vtg1Vt/wepkjQG8zzzSRvIF4C0cA4eJm5RrxSseLl5kctb36P
b3bNvXA1M0UENztVsR4linSUNKwZmwWHE+Tw8x1wM/ePoMFE58ZIPuqsM1hkBcRbfXzRSl32bGbtNtS0mNbiuJKu4IeJ0OO9
iCxbuOCeoHPpqxx7WgpA1ot9qpbvVqkZkqLrT/SaiM/a7UH6uLyQljz7sACP2jPVWuGzrBb6mG9XmWTFZVY7SFywwW9XqC7F
RnI4BnONbrt3b0MkMFFSR/8ARxtiMH7Z75G+8zHJyemtcs5abmwC78eFjd/dkaB9U6edFlu7hwWhrTdNuWSoiZOBlqLckMBD
Y/z4SGiPn06ayKnu8OwrHeodlfSzRrUEXXblZUdo0MZ5OY3HJlxk8Q9ZcEnjAYD1zu/an0SN5I1CThfVYe7WBxbCs8Vwe82+
COknpqiKScAhY3imk7F42UkcllCOAMkh+HoNZhI1wEraX8yWb9QwrZI2zQWGVrLGKL0c2azUtRdKCeW4LcKdpbLVlFhInGWe
nCsfAFO/GHB7tUl9tVNdRVVNOI4TNxVVLDxKTFKvKRBw8uT5Q+PL7utcq7HQ2Kq3ZTyJFCm066G4U1Q6uXVJiSFAwxHJQCAB
4kg8xjm57rU2r0n1lOjKYILi0kSnhBWNwDwjh7vVHL+STdK+NuG4qZ9915+hEgjrlkse3BSsjJORz4mhc+JXp+RHy1Eli8Cg
/YPL3HV03jTpEt4VccK3B+EDu4WZT+2qVEpZZfJc/mNeVmbR9tVe3JPKGo7FoJj/AJMgz5qeo/XTSpi+j1MsX+m5X5HGnVvp
2qYK8KM9nD2p9wI/nXLwoW4SkEHjCvkDHtKD++qyPSCpJrP/AFn9+nNdgw0DAdYOfvDsNNpubK33lB0eSTtKWFe+MsPgef8A
OjdJaJX0qv6HdqVpHIXK7UxP4hFSuP11VdqMFqZmDcLxgOpx+IA/kdXOyObz6B9wUSDM23r5TXMg/wChUxNTyN8HSAf3DWfW
WYU1xVJDwrIDGxPdnofnjVrXetpPminKeKhOw6W7K+wUktHs5KunmHFBXssnA3NEkhQjI7s9mw88a3TZtqttds26Q3GnaCpu
VriWC68mVZAXjKFh9rK8wByDc/HWN2KlS+wVthEaB6qLjhOSGFSmWjTP4gZUH+4eOpTYG9LpTVNqtjs7UtJOZR2aDtXibDSI
Dg8m4Q/vB13MHK2J4a4elyytaCSa0IBovXtkr6eb0e7TqLYJqxLO6dr2cSeq8WOINgkjKliBnu6a2jbN3it3YGGRXhI7SGQH
IkjPQj9D4EHWDQbssFgo4a6nhlqNtVvBLVx0wCJHK5JWdHx1yp5YzxAjnk6kLTUbhg24Lrtwtf7ZVzGZKalhyYUbJ5w54438
cZHmda5Y2XYcj38+16qCZoZypTpc1z+Pyt23lu6J4XJK5C4VR3k6wyrqrnJdaWnt90goErKhaeXtIwTOkcnaSqCSOEAqqk8/
W9XkdKXiv3NUXBWFhkhi7Nmd24qZQAByaZzlMk4PBg45ZGs79J12grLetZtl6d78KdaThpX4YKKEEjggU8zw4JMmAMgMSSAN
RZCI28toqFDGSxwwcqMW7+dVL77rpLFYt67jtNbC3+IPTWppIDzZ0VuJSwbJHDwtgYYcXXXnS6XC13++yXaC3yU1XcKwRCNk
CYcRYOfvZaRTnAz3566korvcJKa3WWO8vPYqeQRrSRSoprJjjhZMD1m5hQxPcPDURv6jr7NuFXqZZ6iWyQCL6VK3E1VVOSwx
g4wrPjl3Qnw1CWVvBRoqB5+1fKLzb+YQOM0p8LPN3zK016AclPpbFcdCWkZv0GqjSsEjqiTjMWB55I1JXvigp6aFzmWXM758
+S/ufjqIHqwk/eOPlrzs7qvsptyVu2HRJU0e8aiUgJSWSWTJ+8ZYkX831WrtIJK5yucBUXn5IB+2r5tunFq9EG77pKvr3iuo
7NTnvIUmpmPw7OEf3DWcytxyM3idKQ0Y1vmqlXRGI44A33Dg/Hp++uRDjDIOpGR7xrsDgFkb2XHCfLwPz0QFonBHJlOfcdUo
Whehm90FBu5rReZhDt/c1NJZbhKekKTY4Jv/AK5Vik9yHVU3TYLhtbcFxs9zhMFyttQ9LUJ4SISpx5HGQe/UfUxgcM8YxFL3
fdPev/O4jWs7gB9LGyo92RZm3RtynjpL/COclVSJhIK4eJVeGKQ/hRj7R1Y0cQ4dk8xRVGyXA1CdujstSgCsEOGOOhB7m5ZB
8QNa1tu4UoornekqZYa9acOz0lKpeGUtlqgAjPZMVw4BzGxPQEa8+Ryy22pWSJwe8MOjDWg2jcX01YpqCqkoa+Ng54Cchhy4
hjn05ZHdyIOt+FxGhzCrux3GBVepfRj6SLJeLnXrEsNrNNHJPU0lcwNJXLwhHk4scMchDd+UJIPq88v981W0XsKyvt69WRhP
GaeKhUTQVI4eNHR1yeDIYcWRzI5DoPMVTeTWwQJXAUOEKGSnhV6GXJzloRgKxP2kP9g1I3qG43O3UlTTXWkqJacQoRS12OJU
9n6uXhKhcZAxjmcd5102YoOyFTS+n/fKKxsrhxOcfgU3/ai9W3W37Tut/jra2r3DXVsdPF2VJBSyGLhZFYLl8guMsO7ngdca
zuoo6GDdNZdqiOOjpoSlGlFQTfSK6biLEcXM8JcKM4zzyMc8DIdy1W6bvS0wNdVyGnVgDUVsC8IY8Tc+LoT5+PlqGsd0gsVU
9RU315qyYFZYrY5llYYOQ0/QDmeQJ9x1ecVG2QDfMnzRRdiXPB4hW9R57qX3Zt97Vu41qIluUYAp1ZUWijwyquRy7Th7gOXU
89Va87ogq44uJStDRLiJc+s7HPFIfM9B7yeudG3Neoq0pV1DJBRxArTUiNxKnMknH2mJJ59PHw1m9wuDVrBVXghU+quefvOu
ZjsY2pbHkTX5/hZ4o3C7kWpnqLxcWfh4p53AVFHwCj8hrlTGDVCngzIEwgKjPGe8j3np8NK0862+CR151cqlVP8ApKep95HL
yGfLVy2NSxbUoG3xcYld6aQxWemkGRU1gGeMjvjiyGPi3AveccuNhkdQ/JOwVzncIqnvpPYbcotv7GRl4tu07TV/CeRuNRwt
MPPs0WKL3xN46zOJeOQDu6n3aXr6uasqZZp5XmnldpJZXOWd2OSSe850kPq4iftPyHu1B7g51RkpDJJaXKdrCZV5snJx5dx/
bSGlIZmgkDpjPQg9CO8HUB7ppejqEQPBPk08vXAyUPcw8x+YzqT2zuW6bG3BTXa1VCx1dOTgkcccqMMMjqeToykgqeRBI1Dz
Rr/Uj/pnuPVT4HXInTISXPZ+K9V92mCQULUb9sy27lslTvDZdO0lpiHHdrGr8VRZ2PV0zzenJ9l/s+y/MAnNZKZqcrPTTccY
OQ6eqy+8dQfy89SNlvV42XdqW82S4S0tVC2Yaqnb5qR4EcirDBHIgjV6+m7G9I7dpWmLZW539uqp4me1VTeLRKC9MT38AZPw
rq/0yexSANVRoN218Y4ZeCQHkzY4Wb3kYz8dO4L9bmgdJUniZmDeooI5fEal9zei3dO16QVldZBXWhxmK8WtxU0kg7iJoiU+
DYPiBqkxxUrA8bzIc/ZQMP1GnzJWZ9Ui0FWK6Xe0SyPJTSVLE49V4FX8+I6j5dyy9j2UMSKviR+w5aYiChBOaioI8oBn/wBt
dlNEhPYQTv4NMwA+Q/nUXTPOtEBoCQZ6m4S8y8r/AKD9hrhCwnAIeTy5gfzq0be2Fuvd8DyWu01DW5OclUwENLGPF5nIQD3t
qfp6DZeyGBrZU3hfx7FFROy26Jv/ACTcnn/2xgKfvHQIXH1OsNz23QTRQm1tmrW0j7gv80lBtinfhkqQB2lU4/yadT7ch7z7
KDmxHIFlu/dMm47gkwp0o6GmjFPQUERylJAOig95OSWY82Yknrou6t0XPcdetRdKlZZYl7KGnhUJBSRjpHGi+qijwX45Oq/H
HJUyhVBZ20PkAHLjy6nzZINvxOXI07RvwjmT4DQkfjbI5AcgPLS1Q0ca9jC3Eo9p/vny8tNtUG1lNDQ0NDSQjJIYzkdDyIPQ
6OYw/OP4r3j+dJaAJByOunVCPHK8RPCcZ6juOlVNPJ7XFC3ivNfl1GjJURSDhqYyT3SJyYe/uP8AznorUwb+jKsgPd7LfI6d
NklObd3DuPa1Q0+3b1WUUr+01DVNEXH4lBHF7iDqzzelDddaP+82u2XbvL3CywyOfe4RWPvzrNnjeM4dSp8xpaCvqqb+jUzR
/wCyQr+mrGTOYKNJCkHOGRWgR79oiCZfRrtiZ+vEIKtB8lnA0qnpRuNC3FaNo7Ts8oPKZLSkrp5hqgyYOs+ku9wmXhkrqp18
GmYj9dNSWc5JLHz56ZxD90VKtm5d6X3dbBtx7krblwnKQGUvGn+1eSL/AGjVbatYKyQDskbkSDlm97aSWnc8yAo8WONKj6LA
O+eTu+yg/c/lqBc51yUjdJw0zzZbIWNfaduQGlJKhY4zDTghG9tz7T/wPLSMs7zEcR9UdFAwB7hpPUK0yQhoaGhpIX//2Q==
]]

local function decodeYuiAvatarBase64(encoded)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for index = 1, #alphabet do
        lookup[string.byte(alphabet, index)] = index - 1
    end

    local compact = string.gsub(encoded, "%s", "")
    if #compact % 4 ~= 0 then
        error("Invalid bundled avatar data length")
    end

    local output = table.create(math.floor(#compact / 4))
    local outputIndex = 0
    for index = 1, #compact, 4 do
        local char1, char2 = string.byte(compact, index, index + 1)
        local char3, char4 = string.byte(compact, index + 2, index + 3)
        if not char1 or not char2 or not char3 or not char4 or char1 == 61 or char2 == 61 then
            error("Invalid bundled avatar data")
        end

        local value1 = lookup[char1]
        local value2 = lookup[char2]
        local value3 = char3 == 61 and 0 or lookup[char3]
        local value4 = char4 == 61 and 0 or lookup[char4]
        local paddedThird = char3 == 61
        local paddedFourth = char4 == 61
        if value1 == nil or value2 == nil or value3 == nil or value4 == nil
            or (paddedThird and not paddedFourth)
            or ((paddedThird or paddedFourth) and index + 3 ~= #compact) then
            error("Invalid bundled avatar data")
        end

        local firstByte = value1 * 4 + math.floor(value2 / 16)
        local secondByte = (value2 % 16) * 16 + math.floor(value3 / 4)
        local thirdByte = (value3 % 4) * 64 + value4
        outputIndex += 1
        if paddedThird then
            output[outputIndex] = string.char(firstByte)
        elseif paddedFourth then
            output[outputIndex] = string.char(firstByte, secondByte)
        else
            output[outputIndex] = string.char(firstByte, secondByte, thirdByte)
        end
    end

    return table.concat(output)
end

local function isValidImageBytes(bytes)
    if type(bytes) ~= "string" or #bytes < 8 then return false end
    -- JPEG, PNG, or WebP/RIFF header
    return string.sub(bytes, 1, 3) == "\255\216\255"
        or string.sub(bytes, 1, 4) == "\137PNG"
        or string.sub(bytes, 1, 4) == "RIFF"
end

local function installBundledImage(fileName, encodedData, forceOverwrite)
    if type(writefile) ~= "function" then
        return false
    end

    local hasPayload = type(encodedData) == "string" and (string.gsub(encodedData, "%s", "") ~= "")
    if not hasPayload then
        if type(isfile) == "function" then
            local existsOk, exists = pcall(isfile, fileName)
            return existsOk and exists == true
        end
        return false
    end

    if not forceOverwrite and type(isfile) == "function" then
        local existsOk, exists = pcall(isfile, fileName)
        if existsOk and exists then
            return true
        end
    end

    local decodeOk, imageBytes = pcall(decodeYuiAvatarBase64, encodedData)
    if not decodeOk or not isValidImageBytes(imageBytes) then
        return false
    end

    local writeOk = pcall(writefile, fileName, imageBytes)
    return writeOk
end

local function installYuiAvatar()
    local a = installBundledImage(YUI_AVATAR_FILE, YUI_AVATAR_BASE64, false)
    local b = installBundledImage(YUI_ORB_FILE, YUI_ORB_BASE64, false)
    return a or b
end

pcall(installYuiAvatar)

----------------------------------------------------------------
-- Arceus X Neo & Universal Executor Compatibility Bridge
----------------------------------------------------------------
local Env = (getgenv and getgenv()) or _G
if Env.YuiHubFree then
    pcall(Env.YuiHubFree)
    Env.YuiHubFree = nil
end

local cloneref = cloneref or clonereference or function(inst) return inst end
local function SafeService(name)
    local ok, svc = pcall(function() return cloneref(game:GetService(name)) end)
    return (ok and svc) or game:GetService(name)
end

local Services = {
    Players           = SafeService("Players"),
    UIS               = SafeService("UserInputService"),
    TweenService      = SafeService("TweenService"),
    ReplicatedStorage = SafeService("ReplicatedStorage"),
    RunService        = SafeService("RunService"),
    VirtualUser       = SafeService("VirtualUser"),
    Lighting          = SafeService("Lighting"),
    Stats             = SafeService("Stats"),
    HttpService       = SafeService("HttpService"),
    TextChatService   = SafeService("TextChatService"),
    Marketplace       = SafeService("MarketplaceService"),
}

local Players           = Services.Players
local UIS               = Services.UIS
local TweenService      = Services.TweenService
local ReplicatedStorage = Services.ReplicatedStorage
local RunService        = Services.RunService
local VirtualUser       = Services.VirtualUser
local Lighting          = Services.Lighting
local Stats             = Services.Stats
local HttpService       = Services.HttpService
local TextChatService   = Services.TextChatService
local Player            = Players.LocalPlayer or Players.PlayerAdded:Wait()

local M = {
    clock = os.clock, floor = math.floor, ceil = math.ceil,
    min = math.min, max = math.max, clamp = math.clamp,
    abs = math.abs, sin = math.sin, cos = math.cos,
    pi = math.pi, sqrt = math.sqrt, log10 = math.log10,
    huge = math.huge, fmtStr = string.format,
}

----------------------------------------------------------------
-- Core Namespaces (Keeps Top-Level Locals Well Below 200)
----------------------------------------------------------------
local Core = {}
local MuscleScope = {
    verified = true,
    score = 0,
    lastCheck = 0,
    placeNameLow = "",
    label = "ML / Copy Ready",
}
local OriginalState = {
    WalkSpeed = 16,
    Captured = false,
}

local LEGIT_GAMEPASS_REBIRTH_COOLDOWN = 7.00
local AUTO_REBIRTH_EXTRA_DELAY = 1.00
local DefaultConfig = {
    AutoRep = false,
    AIFastRep = false,
    FastRep = false,
    RepBurstMode = "Default",
    RepAntiLag = true,
    RepPingGuard = true,
    RepSpeed = 468,
    RepLimiterOpen = false,

    AutoRebirth = false,
    SmartRebirthGuard = true,
    RebirthTargetEnabled = false,
    RebirthTargetValue = 0,

    AutoPunch = false,
    FreezeCharacter = false,

    AutoKillBoss = false,
    SelectedBoss = "Common Boss",

    AntiAFK = true,
    HideNameEnabled = false,
    HideNameAlias = "ANONYMOUS",

    Minimized = false,
    Active = true,
}

local Config = {}
for k, v in pairs(DefaultConfig) do Config[k] = v end

local Runtime = {
    Gen = 0,
    conns = {},
    RepGateOpen = false,
    ActiveRepWorkers = {},
    SessionTokens = {rep = 0, reb = 0, pun = 0, boss = 0},
    UI = {},
    Setters = {},
    Pages = {},
    TabButtons = {},
    activeTabName = "Strength",
    MeowSounds = {},
    SoundContainer = nil,
    antiAfkBlocked = 0,
    antiAfkLastT = 0,
}

----------------------------------------------------------------
-- Core Helpers, Protection, Formatting & Audio
----------------------------------------------------------------
do
    local function getStealthParent()
        if gethui then
            local ok, hui = pcall(gethui)
            if ok and hui then return hui end
        end
        if get_hidden_gui then
            local ok, hui = pcall(get_hidden_gui)
            if ok and hui then return hui end
        end
        local okCore, core = pcall(function() return SafeService("CoreGui") end)
        if okCore and core then return core:FindFirstChild("RobloxGui") or core end
        return Player:WaitForChild("PlayerGui")
    end

    Core.StealthRoot = getStealthParent()

    function Core.randomGuidName()
        local ok, id = pcall(function() return HttpService:GenerateGUID(false):sub(1, 12) end)
        return (ok and ("AXF_" .. id)) or ("AXF_" .. tostring(math.random(100000, 999999)))
    end

    function Core.protectGui(gui)
        pcall(function()
            if syn and syn.protect_gui and not gethui then syn.protect_gui(gui)
            elseif protect_gui and not gethui then protect_gui(gui) end
        end)
        pcall(function() gui:SetAttribute("YuiHubInstance", "Free") end)
        gui.Name = Core.randomGuidName()
        gui.Parent = Core.StealthRoot
        return gui
    end

    function Core.detectExecutor()
        if identifyexecutor then
            local ok, name, ver = pcall(identifyexecutor)
            if ok and name then return tostring(name) .. (ver and (" " .. tostring(ver)) or "") end
        end
        if getexecutorname then
            local ok, name = pcall(getexecutorname)
            if ok and name then return tostring(name) end
        end
        return "Universal Executor"
    end
    Core.ExecutorName = Core.detectExecutor()

    function Core.fireGuiButton(btn)
        if not (btn and btn.Parent and btn:IsA("GuiButton")) then return false end
        local function fireSig(sig)
            if not sig then return false end
            local hit = false
            if type(getconnections) == "function" then
                local okC, conns = pcall(getconnections, sig)
                if okC and type(conns) == "table" and #conns > 0 then
                    for _, conn in ipairs(conns) do
                        if conn then
                            if type(conn.Fire) == "function" and pcall(conn.Fire, conn) then
                                hit = true
                            elseif type(conn.Function) == "function" and pcall(conn.Function) then
                                hit = true
                            end
                        end
                    end
                end
            end
            if not hit and type(firesignal) == "function" and pcall(firesignal, sig) then
                hit = true
            end
            return hit
        end
        local a = fireSig(btn.Activated)
        local b = fireSig(btn.MouseButton1Click)
        local c = fireSig(btn.MouseButton1Down)
        local d = fireSig(btn.MouseButton1Up)
        local t = fireSig(btn.TouchTap)
        local e = false
        if not (a or b or c or d or t) and type(getconnections) == "function" then
            local okI, conns = pcall(getconnections, btn.InputBegan)
            if okI and type(conns) == "table" and #conns > 0 then
                local fakeIn = {UserInputType = Enum.UserInputType.MouseButton1, UserInputState = Enum.UserInputState.Begin, Position = Vector3.zero}
                for _, conn in ipairs(conns) do
                    if conn then
                        if type(conn.Fire) == "function" and pcall(conn.Fire, conn, fakeIn) then e = true
                        elseif type(conn.Function) == "function" and pcall(conn.Function, fakeIn) then e = true end
                    end
                end
            end
        end
        return a or b or c or d or t or e
    end

    function Core.track(c)
        Runtime.conns[#Runtime.conns + 1] = c
        return c
    end

    function Core.forceKillAllRepWorkers()
        Runtime.RepGateOpen = false
        for i = #Runtime.ActiveRepWorkers, 1, -1 do
            local co = Runtime.ActiveRepWorkers[i]
            Runtime.ActiveRepWorkers[i] = nil
            if co and coroutine.status(co) ~= "dead" then
                pcall(coroutine.close, co)
            end
        end
    end

    function Core.makeWindowDraggable(frame, dragZones, trackGlobalConnFn)
        local wDrag, wInput, wStart, wPos = false, nil, nil, nil
        for _, z in ipairs(dragZones) do
            z.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    wDrag = true; wInput = input
                    wStart = Vector2.new(input.Position.X, input.Position.Y)
                    wPos = frame.Position
                end
            end)
        end
        local c1 = UIS.InputChanged:Connect(function(input)
            if not wDrag or not frame.Parent then return end
            if input == wInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - wStart
                frame.Position = UDim2.new(wPos.X.Scale, wPos.X.Offset + d.X, wPos.Y.Scale, wPos.Y.Offset + d.Y)
            end
        end)
        local c2 = UIS.InputEnded:Connect(function(input)
            if wDrag and (input == wInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                wDrag = false; wInput = nil
            end
        end)
        if trackGlobalConnFn then
            trackGlobalConnFn(c1)
            trackGlobalConnFn(c2)
        end
        return c1, c2
    end

    task.spawn(function()
        local ok, info = pcall(function()
            return Services.Marketplace:GetProductInfo(game.PlaceId)
        end)
        if ok and info and info.Name then
            MuscleScope.placeNameLow = info.Name:lower()
        end
    end)

    local WS_SCOPE_KW = {
        machinesfolder = true, rocks = true, bosses = true, spawnedbosses = true,
        bossarena = true, gymsfolder = true,
        gyms = true, machines = true, training = true, chests = true,
        bossmaps = true, arena = true, arenas = true, weights = true,
    }
    local RS_SCOPE_KW = {
        revents = true, muscleevent = true, rebirthremote = true, events = true,
        remotes = true, remoteevents = true, remotefunctions = true, serverevents = true,
        network = true, fortunewheelchances = true, packages = true, knit = true,
        comm = true, signals = true, eventos = true, remotos = true,
    }
    local STAT_BOX_KW = {
        leaderstats = true, data = true, stats = true, playerdata = true,
        profile = true, values = true, hiddenstats = true, playerstats = true,
        datos = true, statsfolder = true, saveddata = true,
    }
    local SCOPE_NAME_KW = {
        "muscle", "legends", "lifting", "gym", "strong", "strength", "power",
        "workout", "rebirth", "fuerza", "forca", "musculo", "buff", "weight",
        "fitness", "titan", "kekuatan", "bodybuild",
    }
    local SCOPE_STAT_KW = {
        "strength", "muscle", "power", "rebirth", "prestige", "durability",
        "fuerza", "forca", "renac", "renasc", "kekuatan", "ketahanan", "agility", "endurance",
    }

    function Core.evaluateMuscleScope(force)
        local now = M.clock()
        if not force and (now - MuscleScope.lastCheck < 4.0) then
            return MuscleScope.verified, MuscleScope.score
        end
        MuscleScope.lastCheck = now
        local score = 0
        local gName = MuscleScope.placeNameLow
        for _, kw in ipairs(SCOPE_NAME_KW) do
            if gName:find(kw, 1, true) then score += 45; break end
        end
        for _, wsChild in ipairs(workspace:GetChildren()) do
            if WS_SCOPE_KW[wsChild.Name:lower()] then score += 15 end
        end
        local directMe = Player:FindFirstChild("muscleEvent")
        local hasValidMe = directMe ~= nil and (directMe:IsA("RemoteEvent") or directMe:IsA("RemoteFunction"))
        if hasValidMe then score += 30 end
        for _, rsChild in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_SCOPE_KW[rsChild.Name:lower()] then score += 12 end
        end
        for _, pChild in ipairs(Player:GetChildren()) do
            if STAT_BOX_KW[pChild.Name:lower()] then
                for _, child in ipairs(pChild:GetChildren()) do
                    if child:IsA("ValueBase") then
                        local cLow = child.Name:lower()
                        for _, skw in ipairs(SCOPE_STAT_KW) do
                            if cLow:find(skw, 1, true) then score += 20; break end
                        end
                    end
                end
            end
        end
        for attrKey in pairs(Player:GetAttributes()) do
            local al = tostring(attrKey):lower()
            for _, skw in ipairs(SCOPE_STAT_KW) do
                if al:find(skw, 1, true) then score += 15; break end
            end
        end
        MuscleScope.score = score
        MuscleScope.verified = (score >= 10) or hasValidMe
        MuscleScope.label = hasValidMe
            and M.fmtStr("ML Core Verified (Score %d)", score)
            or (MuscleScope.verified and M.fmtStr("Universal ML Copy (Score %d)", score) or M.fmtStr("Universal Fallback (Score %d)", score))
        return MuscleScope.verified, MuscleScope.score
    end

    function OriginalState.captureOnce()
        if OriginalState.Captured then return end
        OriginalState.Captured = true
        pcall(function()
            local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed > 0 then OriginalState.WalkSpeed = hum.WalkSpeed end
        end)
    end
    OriginalState.captureOnce()

    local SuffixMap = {}
    local SuffixPairs = {
        {"K",3},{"M",6},{"B",9},{"T",12},{"Qa",15},{"Qi",18},{"Sx",21},{"Sp",24},{"Oc",27},
        {"No",30},{"Dc",33},{"Ud",36},{"Dd",39},{"Td",42},{"Qad",45},{"Qid",48},{"Sxd",51},
        {"Spd",54},{"Ocd",57},{"Nod",60},{"Vg",63},{"Uvg",66},{"Dvg",69},{"Tvg",72},
        {"Qavg",75},{"Qivg",78},{"Sxvg",81},{"Spvg",84},{"Ocvg",87},{"Novg",90},{"Tg",93},
        {"Utg",96},{"Dtg",99},{"Googol",100},{"Googols",100},{"Gg",100},{"Ttg",102},{"Qatg",105},
        {"Qitg",108},{"Sxtg",111},{"Sptg",114},{"Octg",117},{"Notg",120},{"Ce",303}
    }
    for _, p in ipairs(SuffixPairs) do SuffixMap[p[1]:lower()] = p[2] end
    local Suffixes = {
        "","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc","Ud","Dd","Td","Qad","Qid",
        "Sxd","Spd","Ocd","Nod","Vg","Uvg","Dvg","Tvg","Qavg","Qivg","Sxvg","Spvg","Ocvg",
        "Novg","Tg","Utg","Dtg"
    }

    function Core.parseSmartInput(rawInput)
        local trimmed = tostring(rawInput or "0"):gsub("^%s+", ""):gsub("%s+$", "")
        local lowTrim = trimmed:lower()
        local hadOpenTag = false
        if lowTrim:sub(-6) == "[open]" then
            local before = trimmed:sub(1, #trimmed - 6):gsub("%s+$", "")
            if before ~= "" then
                trimmed = before
                hadOpenTag = true
            end
        end
        if trimmed:match("^[%+%-]?[%d,]*%.?%d+[a-zA-Z%%]*%s*%b()$") then
            trimmed = trimmed:gsub("%s*%b()$", "")
        end
        local clean = trimmed:gsub("%s+", ""):gsub(",", "")
        if clean == "" then clean = "0" end
        local low = clean:lower()

        if low == "nan" then
            return {num = 0 / 0, isNaN = true, isInf = false, isPercent = false, pct = 0, opensLimit = false}
        end
        if low == "inf" or low == "infinite" or low == "infinity" or low == "googolplex" then
            return {num = M.huge, isNaN = false, isInf = true, isPercent = false, pct = 100, opensLimit = true}
        end
        if low == "googol" or low == "googols" or low == "gg" then
            return {num = 1e100, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = hadOpenTag}
        end
        local pctNum = low:match("^([%+%-]?%d*%.?%d+)%%$")
        if pctNum then
            local p = M.max(0, tonumber(pctNum) or 0)
            local openL = (p >= 100) or hadOpenTag
            return {num = p, isNaN = false, isInf = openL, isPercent = true, pct = p, opensLimit = openL}
        end
        -- Scientific notation (e.g. 1e100, 2.5e+100, 1e308, 1e309 -> Inf)
        if low:match("^[%+%-]?%d*%.?%d+e[%+%-]?%d+$") then
            local sciVal = tonumber(low)
            if sciVal ~= nil and sciVal == sciVal then
                sciVal = M.max(0, sciVal)
                local isInfV = (sciVal == M.huge)
                return {num = sciVal, isNaN = false, isInf = isInfV, isPercent = false, pct = 0, opensLimit = isInfV or hadOpenTag}
            end
        end
        local numPart, sufPart = clean:match("^([%+%-]?%d*%.?%d+)([a-zA-Z]*)$")
        if not numPart then
            return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
        end
        local exp = 0
        if sufPart ~= "" then
            exp = SuffixMap[sufPart:lower()]
            if exp == nil then
                return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
            end
        end
        local baseN = tonumber(numPart)
        if baseN == nil or baseN ~= baseN then
            return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
        end
        local val = M.max(0, baseN) * (10 ^ exp)
        local openL = (val == M.huge) or hadOpenTag
        return {num = val, isNaN = false, isInf = (val == M.huge), isPercent = false, pct = 0, opensLimit = openL}
    end

    function Core.fmt(n)
        n = tonumber(n) or 0
        if n ~= n then return "NaN" end
        if n == M.huge then return "Inf" end
        local sign = n < 0 and "-" or ""
        n = M.abs(n)
        if n < 1000 then
            return (n % 1 == 0) and (sign .. tostring(n)) or M.fmtStr("%s%.2f", sign, n)
        end
        if n >= 1e100 and n < 1e103 then
            local g = n / 1e100
            local gs = (M.abs(g - M.floor(g + 0.5)) < 0.005) and tostring(M.floor(g + 0.5)) or M.fmtStr("%.2f", g):gsub("0+$", ""):gsub("%.$", "")
            return sign .. gs .. " Googol"
        end
        if n >= 1e103 then
            local exp = M.floor(M.log10(n))
            local mant = n / (10 ^ exp)
            if mant >= 9.995 then mant = mant / 10; exp += 1 end
            return M.fmtStr("%s%.2fe%d", sign, mant, exp)
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.995 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        return M.fmtStr("%s%.2f%s", sign, v, Suffixes[i + 1])
    end

    function Core.fmtCompact(n)
        n = tonumber(n) or 0
        if n ~= n or n <= 0 then return "0" end
        if n == M.huge then return "Inf" end
        if n < 1000 then
            if n >= 100 or n % 1 == 0 then return tostring(M.floor(n + 0.5)) end
            if n >= 10 then return M.fmtStr("%.1f", n):gsub("%.0$", "") end
            return M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
        end
        if n >= 1e100 and n < 1e103 then
            local g = n / 1e100
            local gs = (M.abs(g - M.floor(g + 0.5)) < 0.05) and tostring(M.floor(g + 0.5)) or M.fmtStr("%.1f", g):gsub("%.0$", "")
            return gs .. "Googol"
        end
        if n >= 1e103 then
            local exp = M.floor(M.log10(n))
            local mant = n / (10 ^ exp)
            if mant >= 9.95 then mant = mant / 10; exp += 1 end
            return M.fmtStr("%.1fe%d", mant, exp):gsub("%.0e", "e")
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.95 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        local numStr = (v >= 100) and M.fmtStr("%.0f", v) or M.fmtStr("%.1f", v):gsub("%.0$", "")
        return numStr .. Suffixes[i + 1]
    end

    function Core.fmtExactInt(n)
        n = M.floor(tonumber(n) or 0)
        if n == M.huge then return "Inf" end
        if M.abs(n) >= 1e15 then return Core.fmt(n) end
        return tostring(n):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
    end

    function Core.fmtTime(sec)
        local whole = M.floor(M.max(0, tonumber(sec) or 0))
        return M.fmtStr("%dd %dh %dm %ds", M.floor(whole / 86400), M.floor((whole % 86400) / 3600), M.floor((whole % 3600) / 60), whole % 60)
    end

    function Core.fmtShortEta(sec)
        sec = M.max(0, tonumber(sec) or 0)
        if sec <= 0.1 then return "READY" end
        if sec < 60 then return M.fmtStr("%.1fs", sec) end
        if sec < 3600 then return M.fmtStr("%dm %ds", M.floor(sec / 60), M.floor(sec % 60)) end
        return M.fmtStr("%dh %dm", M.floor(sec / 3600), M.floor((sec % 3600) / 60))
    end

    Runtime.SoundContainer = Instance.new("ScreenGui")
    Runtime.SoundContainer.ResetOnSpawn = false
    Core.protectGui(Runtime.SoundContainer)

    local function buildMeowWav(pitchShift)
        local RATE, DUR = 11025, 0.36
        local N = M.floor(RATE * DUR)
        local function smooth(t) return t * t * (3 - 2 * t) end
        local function pitch(t)
            if t < 0.28 then return (470 * pitchShift) + ((950 - 470) * pitchShift) * smooth(t / 0.28) end
            return (950 * pitchShift) + ((520 - 950) * pitchShift) * smooth((t - 0.28) / 0.72)
        end
        local p1, p2, pcm, peak = 0, 0, table.create(N), 0
        for i = 0, N - 1 do
            local f0 = pitch((i / RATE) / DUR)
            p1 += 2 * M.pi * f0 / RATE
            p2 += 2 * M.pi * (f0 * 1.498) / RATE
            local s = (M.sin(p1) * 0.72 + M.sin(p2) * 0.28) * (M.sin(M.pi * (i / N)) ^ 0.45)
            pcm[i + 1] = s
            if M.abs(s) > peak then peak = M.abs(s) end
        end
        local gain = peak > 0 and (0.90 / peak) or 1
        local bytes = table.create(N)
        for i = 1, N do
            local v = M.floor(M.clamp(pcm[i] * gain, -1, 1) * 32767)
            if v < 0 then v += 65536 end
            bytes[i] = string.char(v % 256, M.floor(v / 256))
        end
        local data = table.concat(bytes)
        local function le32(n) return string.char(n % 256, M.floor(n / 256) % 256, M.floor(n / 65536) % 256, M.floor(n / 16777216) % 256) end
        local function le16(n) return string.char(n % 256, M.floor(n / 256) % 256) end
        return "RIFF" .. le32(36 + #data) .. "WAVEfmt " .. le32(16) .. le16(1) .. le16(1) .. le32(RATE)
            .. le32(RATE * 2) .. le16(2) .. le16(16) .. "data" .. le32(#data) .. data
    end

    task.spawn(function()
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if writefile and getAsset then
                for _, f in ipairs({
                    {name = "yui_sakura_meow1.wav", shift = 1.00},
                    {name = "yui_sakura_meow2.wav", shift = 1.09},
                    {name = "yui_sakura_meow3.wav", shift = 0.94},
                }) do
                    if isfile and not isfile(f.name) then pcall(writefile, f.name, buildMeowWav(f.shift)) end
                    if not isfile or isfile(f.name) then
                        local okA, asset = pcall(getAsset, f.name)
                        if okA and asset then
                            local s = Instance.new("Sound")
                            s.Name = Core.randomGuidName()
                            s.SoundId = asset; s.Volume = 0.85; s.Parent = Runtime.SoundContainer
                            table.insert(Runtime.MeowSounds, s)
                        end
                    end
                end
            end
        end)
    end)

    function Core.playMeowSFX()
        if #Runtime.MeowSounds > 0 then
            local s = Runtime.MeowSounds[math.random(1, #Runtime.MeowSounds)]
            pcall(function() s.TimePosition = 0; s:Play() end)
        end
    end
end

----------------------------------------------------------------
-- Theme & Visibility-Aware UI Construction Primitives (Low Lag)
----------------------------------------------------------------
local Theme = {
    Bg           = Color3.fromRGB(0, 0, 0),
    BgGlass      = Color3.fromRGB(0, 0, 0),
    Header       = Color3.fromRGB(0, 0, 0),
    HeaderAccent = Color3.fromRGB(255, 92, 162),
    SakuraPink   = Color3.fromRGB(255, 138, 194),
    SakuraSoft   = Color3.fromRGB(255, 182, 217),
    CyberCyan    = Color3.fromRGB(92, 242, 214),
    TabBar       = Color3.fromRGB(0, 0, 0),
    TabPill      = Color3.fromRGB(235, 68, 138),
    Panel        = Color3.fromRGB(0, 0, 0),
    Card         = Color3.fromRGB(6, 6, 8),
    SwitchOff    = Color3.fromRGB(44, 34, 62),
    SwitchOn     = Color3.fromRGB(240, 72, 145),
    Green        = Color3.fromRGB(88, 245, 158),
    Red          = Color3.fromRGB(242, 74, 96),
    ThreatRed    = Color3.fromRGB(255, 36, 66),
    Yellow       = Color3.fromRGB(255, 210, 92),
    OutdatedCol  = Color3.fromRGB(255, 155, 72),
    Text         = Color3.fromRGB(248, 244, 255),
    Muted        = Color3.fromRGB(166, 152, 188),
    Stroke       = Color3.fromRGB(118, 78, 162),
}

local UILib = {}
do
    function UILib.new(class, props, parent)
        local inst = Instance.new(class)
        for k, v in pairs(props) do inst[k] = v end
        if parent then inst.Parent = parent end
        return inst
    end
    function UILib.corner(p, r) return UILib.new("UICorner", {CornerRadius = r or UDim.new(0, 8)}, p) end
    function UILib.stroke(p, col, th, tr) return UILib.new("UIStroke", {Color = col or Theme.Stroke, Thickness = th or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, p) end
    function UILib.gradient(p, c1, c2, rot) return UILib.new("UIGradient", {Color = ColorSequence.new(c1, c2), Rotation = rot or 0}, p) end

    function UILib.attachPressSpring(btn)
        local sc = UILib.new("UIScale", {Scale = 1}, btn)
        btn.MouseButton1Down:Connect(function()
            TweenService:Create(sc, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.94}):Play()
        end)
        local function restore()
            TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        end
        btn.MouseButton1Up:Connect(restore)
        btn.MouseLeave:Connect(restore)
    end

    function UILib.createOpenButton(UI, myGen)
        function UI.toggleMainVisibility()
            Core.playMeowSFX()
            if UI.Main then
                local vis = not UI.Main.Visible
                UI.Main.Visible = vis
                if vis and UI.MainScale then
                    local baseS = UI.BaseWindowScale or 1
                    UI.MainScale.Scale = baseS * 0.90
                    TweenService:Create(UI.MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseS}):Play()
                end
            end
        end

        -- PC/Laptop keyboard toggle: press ']' (RightBracket) to open/close Yui Hub Free UI
        Core.track(UIS.InputBegan:Connect(function(input)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if input.KeyCode == Enum.KeyCode.RightBracket then
                if UIS:GetFocusedTextBox() then return end
                UI.toggleMainVisibility()
            end
        end))

        UI.OpenButton = UILib.new("TextButton", {
            Size = UDim2.fromOffset(52, 52), Position = UDim2.new(0, 16, 0.50, 0),
            BackgroundColor3 = Theme.BgGlass, Text = "", AutoButtonColor = false, ClipsDescendants = true,
        }, UI.ToggleGui)
        UILib.corner(UI.OpenButton, UDim.new(1, 0))
        UILib.stroke(UI.OpenButton, Theme.CyberCyan, 1.8, 0.20)
        UILib.attachPressSpring(UI.OpenButton)

        local AvatarMask = UILib.new("Frame", {Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundTransparency = 1, ClipsDescendants = true}, UI.OpenButton)
        UILib.corner(AvatarMask, UDim.new(1, 0))
        UI.Avatar = UILib.new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = "rbxassetid://6023426915"}, AvatarMask)
        UILib.corner(UI.Avatar, UDim.new(1, 0))
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile and isfile("yui_avatar.jpg") then UI.Avatar.Image = getAsset("yui_avatar.jpg") end
        end)
        local freeTag = UILib.new("TextLabel", {
            Size = UDim2.new(1, 0, 0, 13), Position = UDim2.new(0, 0, 1, -13),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.22,
            Text = "FREE", TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 7, ZIndex = 4,
        }, AvatarMask)
        UILib.corner(freeTag, UDim.new(0, 4))

        local dragging, activeInput, dragStartPos, buttonStartPos, moved = false, nil, nil, nil, false
        UI.OpenButton.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; activeInput = input; dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
                buttonStartPos = UI.OpenButton.Position; moved = false
            end
        end)
        Core.track(UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - dragStartPos
                if d.Magnitude > 6 then moved = true end
                if moved then UI.OpenButton.Position = UDim2.new(buttonStartPos.X.Scale, buttonStartPos.X.Offset + d.X, buttonStartPos.Y.Scale, buttonStartPos.Y.Offset + d.Y) end
            end
        end))
        Core.track(UIS.InputEnded:Connect(function(input)
            if dragging and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                dragging = false; activeInput = nil
                if not moved then
                    UI.toggleMainVisibility()
                end
            end
        end))
    end

    function UILib.createControlFactory(Setters, nextOrder)
        local function createStatusLabel(parent, text, color, isHeader, fontSize)
            return UILib.new("TextLabel", {
                Size = UDim2.new(1, -4, 0, 15), BackgroundTransparency = 1, Text = text, TextColor3 = color or Theme.Text,
                Font = isHeader and Enum.Font.GothamBold or Enum.Font.GothamMedium, TextSize = fontSize or 10,
                TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y, ClipsDescendants = true,
                LayoutOrder = nextOrder(), ZIndex = 4,
            }, parent)
        end

        local function createSmallBtn(parent, text, color, callback)
            local holder = UILib.new("Frame", {Size = UDim2.new(1, -4, 0, 22), BackgroundTransparency = 1, LayoutOrder = nextOrder(), ZIndex = 4}, parent)
            local b = UILib.new("TextButton", {Size = UDim2.fromOffset(92, 20), BackgroundColor3 = color or Theme.Red, Text = text, TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 9, ZIndex = 5}, holder)
            UILib.corner(b, UDim.new(0, 5)); UILib.attachPressSpring(b)
            b.MouseButton1Click:Connect(function() Core.playMeowSFX(); if callback then callback() end end)
            return b
        end

        local function createDivider(parent)
            return UILib.new("Frame", {
                Size = UDim2.new(1, -6, 0, 1),
                BackgroundColor3 = Theme.Stroke,
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                LayoutOrder = nextOrder(),
                ZIndex = 4,
            }, parent)
        end

        local function createToggle(parent, pageTag, labelText, key, exclusiveGroup, onToggle)
            local ord = nextOrder()
            local row = UILib.new("TextButton", {
                Size = UDim2.new(1, -6, 0, 26), BackgroundColor3 = Theme.Card,
                BackgroundTransparency = 0, BorderSizePixel = 0,
                Text = "", AutoButtonColor = false, LayoutOrder = ord, ZIndex = 4,
            }, parent)
            UILib.corner(row, UDim.new(0, 6))
            local rowStroke = UILib.stroke(row, Config[key] and Theme.SakuraPink or Theme.Stroke, 1.15, Config[key] and 0.12 or 0.28)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -54, 1, 0), Position = UDim2.fromOffset(9, 0),
                BackgroundTransparency = 1, Text = labelText, TextColor3 = Theme.Text, Font = Enum.Font.GothamSemibold,
                TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5,
            }, row)

            local pill = UILib.new("Frame", {
                Size = UDim2.fromOffset(34, 16), Position = UDim2.new(1, -41, 0.5, -8),
                BackgroundColor3 = Config[key] and Theme.SwitchOn or Theme.SwitchOff, BorderSizePixel = 0, ZIndex = 5,
            }, row)
            UILib.corner(pill, UDim.new(1, 0))
            local pillStroke = UILib.stroke(pill, Config[key] and Theme.SakuraPink or Theme.Stroke, 1, Config[key] and 0.12 or 0.30)
            local knob = UILib.new("Frame", {
                Size = UDim2.fromOffset(12, 12), Position = Config[key] and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2),
                BackgroundColor3 = Theme.Text, BorderSizePixel = 0, ZIndex = 6,
            }, pill)
            UILib.corner(knob, UDim.new(1, 0))

            local function set(state, silent)
                if state and exclusiveGroup then
                    for _, okKey in ipairs(exclusiveGroup) do
                        if okKey ~= key and Config[okKey] and Setters[okKey] then Setters[okKey](false, true) end
                    end
                end
                Config[key] = state
                rowStroke.Color = state and Theme.SakuraPink or Theme.Stroke
                rowStroke.Transparency = state and 0.12 or 0.28
                pillStroke.Color = state and Theme.SakuraPink or Theme.Stroke
                pillStroke.Transparency = state and 0.12 or 0.30
                TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = state and Theme.SwitchOn or Theme.SwitchOff}):Play()
                TweenService:Create(knob, TweenInfo.new(0.20, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)}):Play()
                if onToggle then onToggle(state, silent) end
            end
            Setters[key] = set
            row.MouseButton1Click:Connect(function() Core.playMeowSFX(); set(not Config[key]) end)
        end

        local function createNumberInput(parent, labelText, key, minV, maxV, allowInf, onChange, allowNaN, customFormatFn)
            local row = UILib.new("Frame", {Size = UDim2.new(1, -6, 0, 26), BackgroundColor3 = Theme.Card, BackgroundTransparency = 0, BorderSizePixel = 0, LayoutOrder = nextOrder(), ZIndex = 4}, parent)
            UILib.corner(row, UDim.new(0, 6)); UILib.stroke(row, Theme.Stroke, 1.15, 0.28)
            UILib.new("TextLabel", {
                Size = UDim2.new(1, -104, 1, 0), Position = UDim2.fromOffset(9, 0), BackgroundTransparency = 1,
                Text = labelText, TextColor3 = Theme.Text, Font = Enum.Font.GothamSemibold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5,
            }, row)
            local initDisp = tostring(Config[key])
            if Config[key] == M.huge then initDisp = "Inf"
            elseif customFormatFn then initDisp = customFormatFn(Config[key]) end

            local input = UILib.new("TextBox", {
                Size = UDim2.fromOffset(90, 18), Position = UDim2.new(1, -96, 0.5, -9), BackgroundColor3 = Theme.Bg,
                Text = initDisp, TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 9, ClearTextOnFocus = false, ZIndex = 5,
            }, row)
            UILib.corner(input, UDim.new(0, 5))
            local inStroke = UILib.stroke(input, Theme.Stroke, 1)
            input.Focused:Connect(function() TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.CyberCyan}):Play() end)
            input.FocusLost:Connect(function()
                TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.Stroke}):Play()
                Core.playMeowSFX()
                local parsed = Core.parseSmartInput(input.Text)
                if customFormatFn then
                    local display = customFormatFn(parsed)
                    if display then input.Text = display end
                    if onChange then task.spawn(onChange, parsed) end
                    return
                end
                if allowInf and parsed.isInf then
                    Config[key] = M.huge; input.Text = "Inf"
                else
                    local n = parsed.num
                    if minV ~= nil then n = M.max(minV, n) end
                    if maxV ~= nil and not allowInf then n = M.min(maxV, n) end
                    Config[key] = n
                    if n >= 10000000 then input.Text = Core.fmt(n)
                    elseif n % 1 == 0 then input.Text = tostring(M.floor(n))
                    else input.Text = M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "") end
                end
                if onChange then task.spawn(onChange, Config[key], parsed) end
            end)
            return input
        end

        return createStatusLabel, createSmallBtn, createToggle, createNumberInput, createDivider
    end

    function UILib.createMainChrome(UI, myGen, fullW, fullH, minH)
        UI.ToggleGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 56, IgnoreGuiInset = true})
        Core.protectGui(UI.ToggleGui)
        UI.GUI = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 46, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
        Core.protectGui(UI.GUI)

        UILib.createOpenButton(UI, myGen)

        UI.Main = UILib.new("Frame", {
            Size = UDim2.fromOffset(fullW, fullH),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 22, 0.5, 22),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0, BorderSizePixel = 0, Visible = true, Active = true,
        }, UI.GUI)
        UILib.corner(UI.Main, UDim.new(0, 12))
        UILib.stroke(UI.Main, Theme.SakuraPink, 1.5, 0.20)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        UI.BaseWindowScale = M.min(vp.X, vp.Y) < 540 and M.clamp(M.min(vp.X, vp.Y) / 498, 0.72, 1) or 1
        UI.MainScale = UILib.new("UIScale", {Scale = UI.BaseWindowScale * 0.92}, UI.Main)
        TweenService:Create(UI.MainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = UI.BaseWindowScale}):Play()

        local CyberAccentLine = UILib.new("Frame", {Size = UDim2.new(1, -24, 0, 1), Position = UDim2.fromOffset(12, 34), BackgroundColor3 = Theme.SakuraPink, BackgroundTransparency = 0.30, BorderSizePixel = 0, ZIndex = 6}, UI.Main)

        local Header = UILib.new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 5}, UI.Main)
        UILib.corner(Header, UDim.new(0, 12))
        local StatusOrb = UILib.new("Frame", {
            Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(8, 8),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 7,
        }, Header)
        UILib.corner(StatusOrb, UDim.new(1, 0))
        local orbImg = UILib.new("ImageLabel", {
            Size = UDim2.new(1.24, 0, 1.24, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = "", Visible = false, ZIndex = 8,
        }, StatusOrb)
        UILib.corner(orbImg, UDim.new(1, 0))
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile and isfile(YUI_ORB_FILE) then
                orbImg.Image = getAsset(YUI_ORB_FILE)
                orbImg.Visible = true
            end
        end)

        local HeaderLeft = UILib.new("Frame", {
            Size = UDim2.new(1, -158, 1, 0), Position = UDim2.fromOffset(30, 0),
            BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
        }, Header)
        UILib.new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, HeaderLeft)

        UI.HeaderTitle = UILib.new("TextLabel", {
            Size = UDim2.new(0, 0, 0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
            Text = "🌸 Yui Hub Free  |  WELCOME " .. ((Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name),
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            LayoutOrder = 1, ZIndex = 6,
        }, HeaderLeft)
        UI.HeaderTitleConstraint = UILib.new("UISizeConstraint", {MaxSize = Vector2.new(310, 34)}, UI.HeaderTitle)

        UI.MinPerfLabel = UILib.new("TextLabel", {
            Size = UDim2.new(0, 0, 0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
            RichText = true, Text = "", TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
            Visible = false, LayoutOrder = 2, ZIndex = 6,
        }, HeaderLeft)

        UILib.new("TextLabel", {
            Size = UDim2.fromOffset(78, 14), Position = UDim2.new(1, -138, 0.5, -7), BackgroundTransparency = 1,
            Text = "FREE EDITION", TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6,
        }, Header)

        local MinBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20), Position = UDim2.new(1, -56, 0.5, -10), BackgroundColor3 = Color3.fromRGB(48, 24, 62),
            Text = "—", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 7,
        }, Header)
        UILib.corner(MinBtn, UDim.new(0, 6)); UILib.stroke(MinBtn, Theme.Stroke, 1, 0.4); UILib.attachPressSpring(MinBtn)

        local CloseBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20), Position = UDim2.new(1, -28, 0.5, -10), BackgroundColor3 = Color3.fromRGB(165, 28, 68),
            Text = "X", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 7,
        }, Header)
        UILib.corner(CloseBtn, UDim.new(0, 6)); UILib.attachPressSpring(CloseBtn)
        CloseBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.Main.Visible = false end)

        local edge = 14
        Core.makeWindowDraggable(UI.Main, {
            Header,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 6}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
        }, Core.track)

        UI.TabBar = UILib.new("Frame", {Size = UDim2.new(1, -16, 0, 28), Position = UDim2.fromOffset(8, 39), BackgroundColor3 = Theme.TabBar, BorderSizePixel = 0, ZIndex = 2}, UI.Main)
        UILib.corner(UI.TabBar, UDim.new(0, 7)); UILib.stroke(UI.TabBar, Theme.Stroke, 1.15, 0.18)

        local ActiveTabPill = UILib.new("Frame", {Size = UDim2.new(1 / 5, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Theme.TabPill, BorderSizePixel = 0, ZIndex = 3}, UI.TabBar)
        UILib.corner(ActiveTabPill, UDim.new(0, 5))

        local TabBtnHolder = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 4}, UI.TabBar)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 0)}, TabBtnHolder)

        UI.Content = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 1, -78), Position = UDim2.fromOffset(8, 71),
            BackgroundColor3 = Theme.Panel, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 2,
        }, UI.Main)
        UILib.corner(UI.Content, UDim.new(0, 9)); UILib.stroke(UI.Content, Theme.Stroke, 1.15, 0.18)

        local function formatMinPerfRichText()
            local tel = Runtime.Telemetry
            local fps = M.max(1, M.floor(tonumber(tel and tel.liveRawFPS) or 60))
            local ping = M.max(0, M.floor(tonumber(tel and tel.livePing) or 0))
            local fpsCol = (fps >= 50) and "#58F59E" or ((fps >= 30) and "#FFD25C" or "#F24A60")
            local pingCol = (ping <= 90) and "#5CF2D6" or ((ping <= 160) and "#FFD25C" or "#F24A60")
            return M.fmtStr('<font color="#A698BC">|</font>  <font color="%s">%d FPS</font> <font color="#A698BC">·</font> <font color="%s">%dms</font>', fpsCol, fps, pingCol, ping)
        end
        UI.formatMinPerfRichText = formatMinPerfRichText

        local activeMinTween = nil
        MinBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.Minimized = not Config.Minimized
            MinBtn.Text = Config.Minimized and "+" or "—"
            if activeMinTween then pcall(function() activeMinTween:Cancel() end); activeMinTween = nil end
            if Config.Minimized then
                UI.TabBar.Visible = false; UI.Content.Visible = false; CyberAccentLine.Visible = false
                if UI.KillConfirmTab then UI.KillConfirmTab.Visible = false end
                if UI.HeaderTitleConstraint then UI.HeaderTitleConstraint.MaxSize = Vector2.new(202, 34) end
                if UI.MinPerfLabel then
                    local okF, txt = pcall(formatMinPerfRichText)
                    UI.MinPerfLabel.Text = okF and txt or ""
                    UI.MinPerfLabel.Visible = true
                end
                activeMinTween = TweenService:Create(UI.Main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, minH)})
                activeMinTween:Play()
            else
                if UI.MinPerfLabel then UI.MinPerfLabel.Visible = false end
                if UI.HeaderTitleConstraint then UI.HeaderTitleConstraint.MaxSize = Vector2.new(310, 34) end
                activeMinTween = TweenService:Create(UI.Main, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, fullH)})
                activeMinTween:Play()
                task.delay(0.10, function()
                    if not Config.Minimized and UI.TabBar and UI.Content then
                        UI.TabBar.Visible = true; UI.Content.Visible = true; CyberAccentLine.Visible = true
                    end
                end)
            end
        end)
        return ActiveTabPill, TabBtnHolder
    end

    function UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)
        ActiveTabPill.Size = UDim2.new(1 / #TabNames, -4, 1, -4)
        local function switchTab(tabName)
            Runtime.activeTabName = tabName
            for idx, name in ipairs(TabNames) do
                if name == tabName then
                    TweenService:Create(ActiveTabPill, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Position = UDim2.new((idx - 1) / #TabNames, 2, 0, 2)
                    }):Play()
                    break
                end
            end
            for name, page in pairs(Pages) do
                local isTarget = (name == tabName)
                page.Visible = isTarget
                if isTarget then page.CanvasPosition = Vector2.new(0, 0) end
            end
            for name, btn in pairs(TabButtons) do
                TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TextColor3 = (name == tabName) and Theme.Text or Theme.Muted
                }):Play()
            end
        end

        for _, tName in ipairs(TabNames) do
            local btn = UILib.new("TextButton", {
                Size = UDim2.new(1 / #TabNames, 0, 1, 0), BackgroundTransparency = 1,
                Text = tName, TextColor3 = Theme.Muted, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5,
            }, TabBtnHolder)
            TabButtons[tName] = btn
            local page = UILib.new("ScrollingFrame", {
                Name = tName .. "Page", Size = UDim2.new(1, -12, 1, -10), Position = UDim2.fromOffset(6, 5),
                BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.SakuraPink,
                AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Visible = false, ZIndex = 3,
            }, UI.Content)
            UILib.new("UIPadding", {
                PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4),
            }, page)
            UILib.new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, page)
            Pages[tName] = page
            btn.MouseButton1Click:Connect(function() Core.playMeowSFX(); switchTab(tName) end)
        end
        return switchTab
    end
end

----------------------------------------------------------------
-- Universal Muscle Legends & Copies Remote Registry (Shallow-First Zero Lag)
----------------------------------------------------------------
local Remotes = {
    muscleList = {},
    toolRemotes = {},
    punchRemotes = {},
    combatRemotes = {},
    rebirthList = {},
    autoRebirthSettingRemotes = {},
    questRemotes = {},
    dailyRemotes = {},
    chestRemotes = {},
    genericRewardRemotes = {},
    timeRewardRemotes = {},
    wheelRemotes = {},
    wheelChanceItems = {},
    totalRemotesAudited = 0,
    activeMuscleIdx = 1,
    lastScan = -100,
    deepScannedOnce = false,
    lastDeepScan = -100,
    copyProfile = "Scanning Universal ML Copy...",
    variantByRemote = setmetatable({}, {__mode = "k"}),
    argVariants = {
        {"rep"}, {}, {"Rep"}, {"lift"}, {"Lift"}, {"workout"}, {"train"}, {"click"},
        {"rep", Player}, {{Action = "Rep"}},
    },
    calibratedRemote = nil,
    calibratedArgIdx = setmetatable({}, {__mode = "k"}),
    gainScores = setmetatable({}, {__mode = "k"}),
    zeroGainCounts = setmetatable({}, {__mode = "k"}),
    confirmedRebirthRemote = nil,
    rebirthVariantByRemote = setmetatable({}, {__mode = "k"}),
    rebirthVariants = {
        {"rebirthRequest"}, {}, {"rebirth"}, {"Rebirth"}, {true}, {"doRebirth"}, {"prestige"},
    },
}

do
    local HARD_BLOCK_WORDS = {
        "ban", "kick", "anticheat", "anti_cheat", "antiexploit", "exploit", "cheat",
        "honeypot", "trap", "detect", "flag", "report", "warn", "punish", "security",
        "moderation", "shutdown", "wipe", "resetdata", "webhook", "buy", "purchase",
        "robux", "gamepass", "devproduct", "marketplace", "prompt", "trade", "delete",
        "sell", "teleport", "warp", "serverhop", "donate"
    }
    local RS_REMOTE_DIRS = {
        revents = true, events = true, remotes = true, remoteevents = true,
        remotefunctions = true, serverevents = true, clientevents = true,
        network = true, shared = true, modules = true, packages = true,
        knit = true, services = true, net = true, framework = true,
        comm = true, signals = true, rfunctions = true, gameevents = true,
        eventos = true, remotos = true, replicatedevents = true,
    }
    local RS_SEED_DIRS = {
        revents = true, events = true, remotes = true, remoteevents = true,
        serverevents = true, gameevents = true, eventos = true, remotos = true,
    }
    local TRAIN_TOOL_KW = {
        "weight", "pushup", "push-up", "push up", "situp", "sit-up", "sit up",
        "handstand", "hand-stand", "hand stand", "dumbbell", "barbell", "kettlebell",
        "lift", "workout", "crunch", "curl", "squat", "bench", "exercise",
        "pesa", "mancuerna", "barra", "flexion", "abdominal", "halter", "beban", "barbel",
    }
    local PUNCH_TOOL_KW = {
        "punch", "fist", "combat", "glove", "brawl", "strike", "box",
        "puño", "puno", "golpe", "soco", "tinju", "pukul",
    }

    local function isRemoteObj(inst)
        return inst ~= nil and (inst:IsA("RemoteEvent") or inst:IsA("RemoteFunction"))
    end

    local function getContextStrings(inst)
        local n = inst.Name:lower()
        local p = inst.Parent
        local pLow = (p and p.Name) and p.Name:lower() or ""
        local gp = p and p.Parent or nil
        local gpLow = (gp and gp.Name) and gp.Name:lower() or ""
        local f = inst:GetFullName():lower()
        return n, pLow, gpLow, f
    end

    local function isBlockedRemote(nLow, fLow)
        for _, bad in ipairs(HARD_BLOCK_WORDS) do
            if nLow:find(bad, 1, true) or fLow:find(bad, 1, true) then return true end
        end
        return false
    end

    function Remotes.isPunchToolName(nLow)
        if not nLow or nLow == "" or nLow:find("handstand", 1, true) then return false end
        for i = 1, #PUNCH_TOOL_KW do
            if nLow:find(PUNCH_TOOL_KW[i], 1, true) then return true end
        end
        return false
    end

    function Remotes.findPunchTool()
        for _, box in ipairs({Player.Character, Player:FindFirstChildOfClass("Backpack")}) do
            if box then
                for _, t in ipairs(box:GetChildren()) do
                    if t:IsA("Tool") and Remotes.isPunchToolName(t.Name:lower()) then return t end
                end
            end
        end
        return nil
    end

    local function isValidTrainTool(t)
        if not (t and t:IsA("Tool")) then return false end
        local nl = t.Name:lower()
        if Remotes.isPunchToolName(nl)
            or nl:find("egg") or nl:find("pet") or nl:find("protein")
            or nl:find("shake") or nl:find("food") or nl:find("drink") then
            return false
        end
        for _, kw in ipairs(TRAIN_TOOL_KW) do
            if nl:find(kw, 1, true) then return true end
        end
        return false
    end

    function Remotes.findTrainingTool()
        local char = Player.Character
        if char then
            for _, t in ipairs(char:GetChildren()) do
                if isValidTrainTool(t) then return t end
            end
        end
        local bp = Player:FindFirstChildOfClass("Backpack")
        if bp then
            local tools = bp:GetChildren()
            for _, kw in ipairs(TRAIN_TOOL_KW) do
                for _, t in ipairs(tools) do
                    if isValidTrainTool(t) and t.Name:lower():find(kw, 1, true) then
                        return t
                    end
                end
            end
        end
        return nil
    end

    local function scoreMuscleRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return -1 end
        if n:find("wheel") or n:find("spin") or n:find("quest") or n:find("gift") or n:find("daily")
            or n:find("shop") or n:find("pet") or n:find("egg") or n:find("rebirth") or n:find("prestige")
            or n:find("renac") or n:find("chest") or n:find("code") or n:find("setting")
            or n:find("popup") or n:find("effect") or n:find("notif") or n:find("brawl") or n:find("king") then
            return -1
        end
        local ancTool = inst:FindFirstAncestorOfClass("Tool")
        if ancTool then
            if Remotes.isPunchToolName(ancTool.Name:lower()) then return -1 end
            local tnl = ancTool.Name:lower()
            for idx, kw in ipairs(TRAIN_TOOL_KW) do
                if tnl:find(kw, 1, true) then return M.max(88, 100 - idx) end
            end
            return 88
        end
        local score = -1
        if inst == Player:FindFirstChild("muscleEvent") then score = 105
        elseif n == "muscleevent" then score = 100
        elseif n == "muscleremote" or n == "repevent" or n == "repremote" or n == "liftevent" or n == "liftremote" or n == "dorep" then score = 95
        elseif n == "workoutevent" or n == "workoutremote" or n == "trainevent" or n == "trainremote" or n == "strengthevent"
            or n == "strengthremote" or n == "fuerzaevent" or n == "forcaevent" or n == "addstrength" or n == "gainstrength" then score = 92
        elseif (pLow == "re" or pLow == "rf" or pLow:find("service") or gpLow:find("service") or gpLow:find("knit"))
            and (n:find("gain") or n:find("rep") or n:find("lift") or n:find("workout") or n:find("train")
                or n:find("strength") or n:find("muscle") or n:find("fuerza") or n:find("forca") or n:find("entren")
                or gpLow:find("strength") or gpLow:find("workout") or gpLow:find("muscle") or gpLow:find("train")) then
            score = 90
        elseif n:find("muscle") or n:find("rep") or n:find("lift") or n:find("workout") or n:find("train")
            or n:find("weight") or n:find("dumbbell") or n:find("barbell") or n:find("fuerza") or n:find("forca")
            or n:find("entren") or n:find("trein") or n:find("latihan") or n:find("exercise") then
            score = 84
        elseif f:find("playergui") and (n:find("gain") or n:find("strength") or n:find("rep") or n:find("lift") or n:find("train") or pLow:find("train") or pLow:find("lift")) then
            score = 80
        elseif (f:find("revents") or f:find("events") or f:find("remotes") or f:find("network") or f:find("shared") or f:find("remoteevents") or f:find("serverevents") or f:find("eventos"))
            and (n:find("gain") or n:find("stat") or n:find("strength") or n:find("click") or n:find("curl") or n:find("bench") or n:find("squat") or n:find("power")) then
            score = 72
        end
        if score > 0 and (f:find("replicatedstorage") or f:find("revents") or f:find("packages") or f:find("knit")) then
            score += 4
        end
        return score
    end

    local function isPunchDedicatedRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) or n == "muscleevent" then return false end
        if n:find("wheel") or n:find("spin") or n:find("quest") or n:find("gift") or n:find("pet")
            or n:find("shop") or n:find("rebirth") or n:find("upgrade") or n:find("setting") or n:find("brawl") then
            return false
        end
        local ancTool = inst:FindFirstAncestorOfClass("Tool")
        if ancTool and Remotes.isPunchToolName(ancTool.Name:lower()) then return true end
        if n:find("punch") or n:find("fist") or n:find("melee") or n:find("soco") or n:find("golpe") or n:find("tinju") then
            return true
        end
        return (pLow:find("punch") or pLow:find("combat") or gpLow:find("combat"))
            and (n:find("hit") or n:find("swing") or n:find("attack") or n:find("strike"))
    end

    local function isCombatRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return false end
        if n == "muscleevent" then return false end
        if inst:FindFirstAncestorOfClass("Tool") then return false end
        if n:find("wheel") or n:find("spin") or n:find("quest") or n:find("gift") or n:find("pet")
            or n:find("shop") or n:find("rebirth") or n:find("multiplier") or n:find("upgrade")
            or n:find("stat") or n:find("unlock") or n:find("setting") or n:find("toggle") then
            return false
        end
        if n:find("damage") then
            return n:find("boss") ~= nil
        end
        if n:find("attackboss") or n:find("hitboss") or n:find("bossattack") or n:find("punchboss")
            or n:find("bosshit") or n:find("bossevent") or n:find("bossremote") or n:find("combat") then
            return true
        end
        return (pLow:find("combat") or gpLow:find("combat") or pLow:find("boss") or gpLow:find("boss"))
            and (n:find("hit") or n:find("attack") or n:find("strike") or n:find("swing"))
    end

    local function scoreRebirthRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return -1 end
        if n:find("shop") or n:find("gamepass") or n:find("robux") or n:find("pet") or n:find("setting")
            or n:find("gui") or n:find("ui") or n:find("autorebirth") or n:find("toggle") then
            return -1
        end
        if n == "rebirthremote" or n == "rebirthevent" then return 100 end
        if n == "rebirthfunction" or n == "dorebirth" or n == "rebirthserver" or n == "prestigeremote"
            or n == "prestigeevent" or n == "renacerremote" or n == "renacerevent" or n == "ascendremote" then
            return 94
        end
        if (pLow:find("rebirth") or gpLow:find("rebirth") or pLow:find("prestige") or gpLow:find("prestige")
            or pLow:find("renac") or gpLow:find("renac") or pLow:find("ascend"))
            and (n:find("request") or n:find("do") or n:find("trigger") or n:find("rebirth")
                or n:find("prestige") or n:find("renac") or n:find("ascend") or pLow == "re" or pLow == "rf") then
            return 90
        end
        if n:find("rebirth") or n:find("prestige") or n:find("renac") or n:find("renasc") or n:find("ascension") or n:find("superrebirth") then
            return 84
        end
        return -1
    end

    local function classifyRewardRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return nil end
        if n:find("wheel") or n:find("spin") or pLow:find("wheel") then return "wheel" end
        if n:find("quest") or pLow:find("quest") then return "quest" end
        if n:find("daily") or pLow:find("daily") or n:find("streak") or n:find("login") or n:find("calendar") or n:find("dayreward") then return "daily" end
        if n:find("chest") then return "chest" end
        if n:find("freegift") or n:find("playtime") or n:find("timegift") or n:find("timereward") or n:find("freereward")
            or n:find("online") or n:find("session") or n:find("present")
            or pLow:find("freegift") or pLow:find("playtime") or pLow:find("timegift") or pLow:find("timereward")
            or gpLow:find("freegift") or gpLow:find("playtime") then
            return "time"
        end
        if (n:find("gift") or pLow:find("gift") or pLow:find("present")) and not (n:find("trade") or n:find("send") or n:find("gamepass") or n:find("robux")) then
            return "time"
        end
        if n:find("reward") or n:find("claim") or n:find("benefit") or pLow:find("reward") or gpLow:find("reward") then
            return "generic"
        end
        return nil
    end

    local function scoreGiftRemote(inst)
        local n = inst.Name:lower()
        local p = (inst.Parent and inst.Parent.Name or ""):lower()
        if n == "freegiftclaimremote" or n == "claimfreegiftremote" or n == "playtimerewardremote" or n == "claimgiftremote" then return 120 end
        if n == "freegiftsremote" or n == "freegiftremote" or n == "giftclaimremote" or n == "claimplaytimereward" or n == "claimtimegift" or n == "timerewardremote" then return 110 end
        if n:find("freegift") or n:find("playtime") or n:find("timegift") or n:find("timereward") or n:find("claimgift") or n:find("giftclaim") then return 95 end
        if p:find("freegift") or p:find("playtime") or p:find("timegift") or p:find("timereward") then return 90 end
        if n:find("gift") or p:find("gift") then return 75 end
        if n:find("freereward") or n:find("claimreward") then return 60 end
        if n:find("reward") or n:find("claim") then return 40 end
        return 20
    end

    local function pushUnique(list, inst, atFront)
        if not isRemoteObj(inst) then return end
        local cInst = cloneref(inst)
        for idx, existing in ipairs(list) do
            if existing == cInst then
                if atFront and idx > 1 then
                    table.remove(list, idx)
                    table.insert(list, 1, cInst)
                end
                return
            end
        end
        if atFront then table.insert(list, 1, cInst)
        else list[#list + 1] = cInst end
    end

    local function collectRemoteRoots(forceDeep, now)
        local roots, rootSeen = {}, {}
        local function addRoot(c)
            if c and not rootSeen[c] then
                rootSeen[c] = true
                roots[#roots + 1] = c
            end
        end
        addRoot(Player)
        addRoot(Player:FindFirstChildOfClass("Backpack"))
        addRoot(Player.Character)
        for _, ch in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_REMOTE_DIRS[ch.Name:lower()] then addRoot(ch) end
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            local nl = ch.Name:lower()
            if nl:find("event") or nl:find("remote") or nl:find("network") or nl:find("boss") or nl:find("chest") then
                addRoot(ch)
            end
        end
        if forceDeep or not Remotes.deepScannedOnce then
            Remotes.deepScannedOnce = true
            Remotes.lastDeepScan = now
            addRoot(ReplicatedStorage)
        end
        return roots
    end

    local function scanContainerRemotes(root, seen, buckets)
        if not root then return end
        for _, inst in ipairs(root:GetDescendants()) do
            if not seen[inst] and isRemoteObj(inst) then
                seen[inst] = true
                buckets.audited += 1
                local cInst = cloneref(inst)
                local mScore = scoreMuscleRemote(inst)
                if mScore > 0 then
                    local adjScore = mScore + ((Remotes.gainScores[cInst] or 0) * 20) - ((Remotes.zeroGainCounts[cInst] or 0) * 10)
                    buckets.mCandidates[#buckets.mCandidates + 1] = {
                        remote = cInst, score = adjScore, name = inst.Name,
                        isToolRemote = (inst:FindFirstAncestorOfClass("Tool") ~= nil),
                    }
                end
                if isPunchDedicatedRemote(inst) then
                    pushUnique(buckets.pList, inst, false)
                end
                if isCombatRemote(inst) then
                    buckets.cList[#buckets.cList + 1] = cInst
                end
                local rScore = scoreRebirthRemote(inst)
                if rScore > 0 then
                    buckets.rCandidates[#buckets.rCandidates + 1] = {remote = cInst, score = rScore, name = inst.Name}
                end
                local snLow, _, _, sfLow = getContextStrings(inst)
                if not isBlockedRemote(snLow, sfLow) and not (snLow:find("shop") or snLow:find("gamepass") or snLow:find("robux")) then
                    if snLow:find("autorebirth")
                        or snLow == "changesetting" or snLow == "changesettings" or snLow == "changesettingsevent" or snLow == "changesettingevent"
                        or snLow == "settingevent" or snLow == "settingsevent"
                        or snLow == "settingremote" or snLow == "settingsremote"
                        or snLow == "updatesetting" or snLow == "togglesetting" then
                        pushUnique(buckets.arSetList, inst, snLow:find("autorebirth") ~= nil)
                    end
                end
                local rKind = classifyRewardRemote(inst)
                local targetList = rKind and buckets.rewardMap[rKind] or nil
                if targetList then
                    pushUnique(targetList, inst, false)
                    if rKind == "generic" then pushUnique(buckets.tList, inst, false) end
                end
            end
        end
    end

    local function seedKnownRewardRemotes(buckets)
        local knownTimeNames = {
            "freeGiftClaimRemote", "claimFreeGiftRemote", "claimGiftRemote", "freeGiftsRemote",
            "freeGiftRemote", "giftClaimRemote", "playtimeRewardRemote", "timeRewardRemote",
            "claimPlaytimeReward", "claimTimeGift", "claimFreeReward", "freeRewardRemote",
        }
        for _, rsDir in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_SEED_DIRS[rsDir.Name:lower()] then
                for _, tName in ipairs(knownTimeNames) do
                    pushUnique(buckets.tList, rsDir:FindFirstChild(tName), tName == "freeGiftClaimRemote")
                end
                pushUnique(buckets.qList, rsDir:FindFirstChild("questsEvent") or rsDir:FindFirstChild("questEvent"), true)
                pushUnique(buckets.wList, rsDir:FindFirstChild("openFortuneWheelRemote"), true)
                pushUnique(buckets.chList, rsDir:FindFirstChild("checkChestRemote") or rsDir:FindFirstChild("chestRemote"), true)
                for _, dName in ipairs({"dailyRewardRemote", "dailyRewardEvent", "claimDailyRemote", "dailyClaimRemote", "dailyLoginRemote", "dailyEvent"}) do
                    pushUnique(buckets.dList, rsDir:FindFirstChild(dName), true)
                end
                for _, gName in ipairs({"claimRewardRemote", "rewardRemote", "rewardEvent", "claimRemote", "benefitsRemote"}) do
                    local gr = rsDir:FindFirstChild(gName)
                    if gr then
                        pushUnique(buckets.gList, gr, true)
                        pushUnique(buckets.tList, gr, false)
                    end
                end
            end
        end
        for _, tName in ipairs({"freeGiftClaimRemote", "claimFreeGiftRemote", "playtimeRewardRemote"}) do
            local direct = ReplicatedStorage:FindFirstChild(tName, true)
            if direct then pushUnique(buckets.tList, direct, tName == "freeGiftClaimRemote") end
        end
    end

    function Remotes.refresh(force)
        local now = M.clock()
        if not force and (now - Remotes.lastScan < 2.0) and (#Remotes.muscleList > 0) then
            return
        end
        Remotes.lastScan = now
        Core.evaluateMuscleScope(false)

        local qList, dList, chList, gList, tList, wList = {}, {}, {}, {}, {}, {}
        local buckets = {
            mCandidates = {}, rCandidates = {}, cList = {}, pList = {}, arSetList = {},
            qList = qList, dList = dList, chList = chList, gList = gList, tList = tList, wList = wList,
            rewardMap = {quest = qList, daily = dList, chest = chList, time = tList, generic = gList, wheel = wList},
            audited = 0,
        }
        local seen = {}

        local directMuscle = Player:FindFirstChild("muscleEvent")
        if isRemoteObj(directMuscle) then
            seen[directMuscle] = true; buckets.audited += 1
            local cDirect = cloneref(directMuscle)
            local adj = 105 + ((Remotes.gainScores[cDirect] or 0) * 20) - ((Remotes.zeroGainCounts[cDirect] or 0) * 10)
            buckets.mCandidates[1] = {remote = cDirect, score = adj, name = directMuscle.Name, isToolRemote = false}
        end

        for _, root in ipairs(collectRemoteRoots(force, now)) do
            scanContainerRemotes(root, seen, buckets)
        end
        seedKnownRewardRemotes(buckets)

        local wheelChanceList = {}
        local chancesFolder = ReplicatedStorage:FindFirstChild("fortuneWheelChances") or ReplicatedStorage:FindFirstChild("fortuneWheelChances", true)
        if chancesFolder then
            local exactFW = chancesFolder:FindFirstChild("Fortune Wheel")
            if exactFW then wheelChanceList[1] = exactFW end
            for _, ch in ipairs(chancesFolder:GetChildren()) do
                if ch ~= exactFW then wheelChanceList[#wheelChanceList + 1] = ch end
            end
        end
        if #wList == 0 then
            local directWheel = ReplicatedStorage:FindFirstChild("openFortuneWheelRemote", true)
            if directWheel then pushUnique(wList, directWheel, true) end
        end

        Remotes.totalRemotesAudited = M.max(Remotes.totalRemotesAudited, buckets.audited)
        table.sort(buckets.mCandidates, function(a, b) return a.score > b.score end)
        table.sort(buckets.rCandidates, function(a, b) return a.score > b.score end)

        Remotes.muscleList = {}; Remotes.toolRemotes = {}; Remotes.combatRemotes = buckets.cList; Remotes.punchRemotes = buckets.pList
        local seenMus = {}
        for i = 1, #buckets.mCandidates do
            local item = buckets.mCandidates[i]
            if item.remote and not seenMus[item.remote] then
                seenMus[item.remote] = true
                Remotes.muscleList[#Remotes.muscleList + 1] = item.remote
                if item.isToolRemote then Remotes.toolRemotes[#Remotes.toolRemotes + 1] = item.remote end
                if #Remotes.muscleList >= 10 then break end
            end
        end
        if Remotes.activeMuscleIdx > #Remotes.muscleList then Remotes.activeMuscleIdx = 1 end

        Remotes.rebirthList = {}
        local seenReb = {}
        for i = 1, #buckets.rCandidates do
            local item = buckets.rCandidates[i]
            if item.remote and not seenReb[item.remote] then
                seenReb[item.remote] = true
                Remotes.rebirthList[#Remotes.rebirthList + 1] = item.remote
                if #Remotes.rebirthList >= 8 then break end
            end
        end

        table.sort(tList, function(a, b)
            return scoreGiftRemote(a) > scoreGiftRemote(b)
        end)
        Remotes.autoRebirthSettingRemotes = buckets.arSetList
        Remotes.questRemotes = qList; Remotes.dailyRemotes = dList
        Remotes.chestRemotes = chList; Remotes.genericRewardRemotes = gList
        Remotes.timeRewardRemotes = tList; Remotes.wheelRemotes = wList
        Remotes.wheelChanceItems = wheelChanceList

        if #Remotes.muscleList > 0 and not MuscleScope.verified then
            MuscleScope.score = M.max(MuscleScope.score, 25)
            MuscleScope.verified = true
            MuscleScope.label = M.fmtStr("ML / Copy Verified (Score %d)", MuscleScope.score)
        end
        if #buckets.mCandidates > 0 then
            local top = buckets.mCandidates[1]
            Remotes.copyProfile = (top.score >= 100) and ("ML Core Exact (" .. top.name .. ")") or ("ML Copy (" .. top.name .. ")")
        else
            Remotes.copyProfile = MuscleScope.label
        end
    end

    function Remotes.getPrimaryMuscle()
        if Remotes.lastScan < 0 then
            Remotes.calibratedRemote = nil
            Remotes.refresh(true)
        end
        if Remotes.calibratedRemote and Remotes.calibratedRemote.Parent and isRemoteObj(Remotes.calibratedRemote) then
            return Remotes.calibratedRemote
        end
        for i = #Remotes.muscleList, 1, -1 do
            local r = Remotes.muscleList[i]
            if not (r and r.Parent and isRemoteObj(r)) then table.remove(Remotes.muscleList, i) end
        end
        if #Remotes.muscleList == 0 then Remotes.refresh(true) end
        if #Remotes.muscleList == 0 then
            local direct = Player:FindFirstChild("muscleEvent")
            if isRemoteObj(direct) and direct.Parent then return cloneref(direct) end
            return nil
        end
        return Remotes.muscleList[M.clamp(Remotes.activeMuscleIdx, 1, #Remotes.muscleList)]
    end

    function Remotes.getAllRebirth()
        for i = #Remotes.rebirthList, 1, -1 do
            local r = Remotes.rebirthList[i]
            if not (r and r.Parent and isRemoteObj(r)) then table.remove(Remotes.rebirthList, i) end
        end
        if #Remotes.rebirthList == 0 then Remotes.refresh(true) end
        return Remotes.rebirthList
    end

    function Remotes.rotateRepVariant(remote)
        if not remote then return false end
        local cur = Remotes.variantByRemote[remote] or 1
        local nextIdx = (cur % #Remotes.argVariants) + 1
        Remotes.variantByRemote[remote] = nextIdx
        return nextIdx == 1
    end
end

----------------------------------------------------------------
-- Forward-Declared Perf & Telemetry State Tables
----------------------------------------------------------------
local Perf = {
    frameBudgetSec = 0.0016,
    pingJitterMs = 0,
    lastRawPing = 0,
    netSendKbps = 0,
    frameProtectActive = false,
    lastSweepT = 0,
}

local Telemetry = {
    strStartTime = M.clock(), rebStartTime = M.clock(), punStartTime = M.clock(),
    baseStr = nil, baseDura = nil, baseReb = nil,
    strPredictor = nil, duraPredictor = nil, repTracker = nil, punchTracker = nil,
    punchesTotal = 0, rebCooldownLeft = 0, rebHasServerCd = false,
    rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN, lastRebGainPerCycle = 0,
    lastRebFire = 0, lastConfirmedRebirthTime = 0, lastKnownRebirthCount = nil,
    rebInvokeInFlight = false, rebInvokeStart = 0, rebConfirmedSeq = 0,
    rebTargetReached = false, gamepassAutoRebDisabled = false, lastGamepassDisableT = 0,
    cachedGuiRebReq = nil, cachedGuiRebReqForCount = nil, lastGuiRebScan = 0,
    liveRawFPS = 60, smoothFPS = 60, livePing = 0, rawPing = 0, smoothPing = 0, baselinePing = 65,
    liveFrameMs = 16.6, smoothFrameMs = 16.6, aiCurrentRepRate = 180,
    aiState = "CALIBRATING", aiOptimalCap = 0,
    fastRepEffRate = 468, fastRepState = "EXACT",
}
Runtime.Telemetry = Telemetry

----------------------------------------------------------------
-- Combat & Boss Auto-Kill Engine (Universal Rig Discovery + Fast Punch + Pre-Damage Cooldown Dodge)
----------------------------------------------------------------
local Combat = {
    char = nil, tool = nil, cachedTool = nil, lastToolLookup = -100,
    tracks = {}, trackIdx = 1, lastTrackTrigger = -100,
    lastTargetScan = -100, lastDeepScan = -100,
    candidateBossModels = {}, rockTargets = {}, bossTargets = {}, playerTargets = {},
    adorneeGuiByModel = setmetatable({}, {__mode = "k"}),
    activeArm = 1, swingProgress = 1, rigType = nil, joints = {}, origC0 = {},
    rfInFlight = setmetatable({}, {__mode = "k"}),
}

local BossEngine = {
    kills = 0,
    normalKills = 0,
    damageDealt = 0,
    liveDps = 0,
    evadingAOE = false,
    evadeHoldCF = nil,
    evadeStartedAt = 0,
    evadeMinUntil = 0,
    reDodgeLockUntil = 0,
    smoothHoverY = nil,
    arenaCenter = nil,
    arenaFloorY = nil,
    lastFloorRayT = -100,
    isCharging = false,
    chargeKind = nil,
    chargePct = 0,
    chargeRemSec = 0,
    chargeStartT = 0,
    chargeEndT = 0,
    chargeSigKey = nil,
    skillChargeCount = 0,
    ultChargeCount = 0,
    lastSkillStartT = 0,
    lastUltStartT = 0,
    avgSkillInterval = 0,
    avgUltInterval = 0,
    evadeUntil = 0,
    aoeFlagUntil = 0,
    postAttackHoldUntil = 0,
    wasTelegraphActive = false,
    wasImmediateHazard = false,
    dodgeEscapeDir = nil,
    trackedDangerInsts = setmetatable({}, {__mode = "k"}),
    recentSpawnedParts = setmetatable({}, {__mode = "k"}),
    staticArenaParts = setmetatable({}, {__mode = "k"}),
    seenHiddenParts = setmetatable({}, {__mode = "k"}),
    engagedAt = 0,
    streamSettleUntil = 0,
    pendingPostSettleSnap = false,
    activeDangerParts = {},
    lastAttackCF = nil,
    lastAttackRad = 0,
    spawnedPartTimes = setmetatable({}, {__mode = "k"}),
    watchCache = setmetatable({}, {__mode = "k"}),
    lastSafeDist = 380,
    lastAtkImpact = nil,
    seqStart = nil,
    seqTotal = nil,
    tweenStartPos = nil,
    tweenStartT = 0,
    tweenElapsed = 0,
    tweenDur = 0,
    tweenTargetModel = nil,
    hasLandedOnHead = false,
    bossCfgLoaded = false,
    bossCfgCheckedAt = -100,
    bossCfgMap = {},
    statusText = "Action: Inactive",
    currentBossModel = nil,
    currentBossHum = nil,
    currentTargetObj = nil,
    prevEngagedModel = nil,
    prevEngagedHP = nil,
    lastTrackedBossModel = nil,
    lastBossDeathPos = nil,
    savedOriginCF = nil,
    collectingChest = false,
    chestWaitUntil = 0,
    skipBeachAfterHop = false,
    skipBeachUntil = 0,
    chestFoundAt = 0,
    chestLastTriggerT = 0,
    chestLastScanT = -100,
    chestTriggerCount = 0,
    trackedChest = nil,
    trackedChestPrompt = nil,
    ignoredChests = setmetatable({}, {__mode = "k"}),
    countedDead = setmetatable({}, {__mode = "k"}),
    lastAttackSeq = nil,
    lastAoeCheck = -100,
    cachedTopOffset = setmetatable({}, {__mode = "k"}),
    lastSafeSpot = nil,
    lastHoverCF = nil,
    noClipBackup = setmetatable({}, {__mode = "k"}),
    noClipChar = nil,
    noClipConn = nil,
    hitboxBackup = setmetatable({}, {__mode = "k"}),
    expandedHitboxModel = nil,
    arenaRadius = 108,
    OPTIONS = {
        {label = "Common Boss",        keys = {"common"},                               tier = "common"},
        {label = "Rare Boss",          keys = {"rare"},                                 tier = "rare"},
        {label = "Epic Boss",          keys = {"epic"},                                 tier = "epic"},
        {label = "Legendary Boss",     keys = {"legendary", "%f[%a]legend%f[%A]"},      tier = "legendary"},
        {label = "Mythic Boss",        keys = {"mythic", "mythical"},                   tier = "mythic"},
        {label = "Rainbow/Admin Boss", keys = {"rainbow", "admin", "rgb", "chroma"},    tier = "rainbow"},
        {label = "All Bosses (Auto)",  keys = {"*"},                                    tier = nil},
    },
}

do
    local CollectionService = nil
    pcall(function() CollectionService = SafeService("CollectionService") end)

    local BOSS_TITLE_KW = {"boss", "golem", "overlord", "colossus"}
    local EXPLICIT_TIER_KW = {"common", "rare", "epic", "legendary", "mythic", "mythical", "rainbow", "admin"}
    local BOSS_TIER_KW = {
        "common", "rare", "epic", "legendary", "mythic", "mythical", "rainbow", "admin",
        "titan", "champion", "guardian", "omega", "supreme", "mutant"
    }
    local PET_SKIP_KW = {"%f[%a]pet%f[%A]", "%f[%a]pets%f[%A]", "evolved", "follower", "companion", "%f[%a]egg%f[%A]"}
    local STRICT_PROP_SKIP_KW = {
        "spawner", "refresh", "viewreward", "rewards", "button", "prompt",
        "sign", "board", "screen", "monitor", "pillar", "stair", "platform", "stage",
        "lobby", "pedestal", "teleporter", "leaderboard", "statue", "captain",
        "shopkeeper", "shop", "store", "vendor", "merchant", "seller", "dealer",
        "quest", "trainer", "guide", "giver", "portal", "teleport", "%f[%a]door%f[%A]", "%f[%a]gate%f[%A]",
        "chest", "wheel", "booth", "punchingbag", "npc", "arena", "baseplate", "stand", "dummy", "display"
    }
    local SCENERY_ONLY_SKIP_KW = {
        "%f[%a]rock%f[%A]", "%f[%a]rocks%f[%A]", "boulder", "machine", "bench", "squat",
        "treadmill", "deadlift", "pullup", "barbell", "dumbbell", "weight"
    }
    local ANCESTOR_SKIP_KW = {"pets", "eggs", "rocks", "machines", "leaderboard", "statue", "shop", "quest", "portal"}
    local ROCK_KW = {"rock", "stone", "boulder", "punching", "crystal", "meteor", "jungle", "legends", "king", "inferno", "mystic", "frozen", "golden"}
    local BOSS_FOLDER_KW = {"boss", "bosses", "activeboss", "bossevent", "bossarena", "raid", "raids"}
    local BOSS_CS_TAGS = {"BossEventBoss", "Boss", "ActiveBoss", "Enemy"}
    local PURE_SKIP_FOLDERS = {
        "pets", "eggs", "vfx", "debris", "trees", "water", "clouds", "effects", "particles",
        "building", "buildings", "decor", "props", "road", "roads", "shop", "shops",
        "leaderboard", "leaderboards", "statue", "statues", "rocks", "machines", "weights", "bench", "treadmill"
    }
    local EXACT_SKIP_MODELS = {
        map = true, world = true, islands = true, island = true, city = true, terrain = true,
        scenery = true, lobby = true, spawn = true, spawns = true, gyms = true, gym = true,
        decor = true, decorations = true, props = true, buildings = true, roads = true,
        lighting = true, scriptables = true, water = true, clouds = true, rocks = true,
        machinesfolder = true, machines = true, pets = true, eggs = true, shops = true, shop = true,
    }
    local AOE_KW = {
        "aoe", "ult", "ultimate", "shockwave", "slam", "warning", "danger", "blast",
        "laser", "beam", "explosion", "meteor", "nova", "hazard", "smash", "stomp",
        "telegraph", "redzone", "dangerzone"
    }
    local RARITY_INDEX_NAMES = {"common", "rare", "epic", "legendary", "mythic", "rainbow"}

    local function getBossEventModelMeta(modelName)
        if not modelName or modelName == "" then return nil end
        local now = M.clock()
        if not BossEngine.bossCfgLoaded and (now - BossEngine.bossCfgCheckedAt >= 10.0) then
            BossEngine.bossCfgCheckedAt = now
            pcall(function()
                local sharedDir = ReplicatedStorage:FindFirstChild("shared") or ReplicatedStorage:FindFirstChild("Shared")
                local cfgDir = sharedDir and (sharedDir:FindFirstChild("config") or sharedDir:FindFirstChild("Config"))
                local mod = (cfgDir and cfgDir:FindFirstChild("BossEventConfig")) or ReplicatedStorage:FindFirstChild("BossEventConfig")
                if mod and mod:IsA("ModuleScript") then
                    local okReq, cfg = pcall(require, mod)
                    if okReq and type(cfg) == "table" then
                        BossEngine.bossCfgLoaded = true
                        local map = {}
                        local rarities = cfg.RARITIES or cfg.Rarities or cfg.TIERS or cfg
                        if type(rarities) == "table" then
                            for k, entry in pairs(rarities) do
                                if type(entry) == "table" then
                                    local rName = entry.Rarity or entry.Name or entry.Tier or entry.Id
                                        or ((type(k) == "number") and RARITY_INDEX_NAMES[k])
                                        or ((type(k) == "string") and k) or ""
                                    local dName = entry.DisplayName or entry.BossName or entry.Title or ""
                                    local combined = (tostring(rName) .. " " .. tostring(dName)):lower():gsub("^%s+", ""):gsub("%s+$", "")
                                    if combined ~= "" then
                                        for _, mField in ipairs({"BossModel", "ModelName", "Model", "RigName", "BossName", "DisplayName"}) do
                                            local mv = entry[mField]
                                            local ms = (typeof(mv) == "Instance" and mv.Name) or (type(mv) == "string" and mv) or nil
                                            if ms and ms ~= "" then
                                                local mLow = ms:lower()
                                                map[mLow] = map[mLow] and (map[mLow] .. " | " .. combined) or combined
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        BossEngine.bossCfgMap = map
                    end
                end
            end)
        end
        return BossEngine.bossCfgMap[modelName:lower()]
    end

    local cachedBossHitParts = setmetatable({}, {__mode = "k"})
    local cachedBossTags = setmetatable({}, {__mode = "k"})
    local cachedBossHpRef = setmetatable({}, {__mode = "k"})
    local excludedModelCache = setmetatable({}, {__mode = "k"})
    local cachedBodyStats = setmetatable({}, {__mode = "k"})
    local cachedExtMeta, lastExtMetaScan = "", -100
    local cachedGuiBarLbl, lastGuiBarScan, cachedGuiBarHp, cachedGuiBarMax = nil, -100, 0, 0

    local HP_SUFFIX = {k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24, oc = 1e27, no = 1e30, dc = 1e33}
    local function parseCompactNum(str)
        if not str or str == "" then return nil end
        local clean = tostring(str):gsub(",", ""):gsub("%s+", "")
        local nStr, suf = clean:match("^([%d%.]+)([a-zA-Z]*)$")
        local n = tonumber(nStr)
        if not n then return nil end
        if suf and suf ~= "" then
            local mult = HP_SUFFIX[suf:lower()]
            if mult then return n * mult end
        end
        return n
    end

    local function parseHpFractionText(rawTxt)
        if not rawTxt or rawTxt == "" then return nil, nil end
        local plain = tostring(rawTxt):gsub("<[^>]+>", " ")
        local low = plain:lower()
        if low:find("strength") or low:find("rebirth") or low:find("gem") or low:find("coin")
            or low:find("token") or low:find("price") or low:find("buy") or low:find("equip")
            or low:find("player") or low:find("brawl") or low:find("gift") or low:find("spin")
            or low:find("level") or low:find("lvl") or low:find("mastery") then
            return nil, nil
        end
        local lhs, rhs = plain:match("([%d%.,]+%s*[a-zA-Z]*)%s*/%s*([%d%.,]+%s*[a-zA-Z]*)")
        if lhs and rhs then
            local h, mx = parseCompactNum(lhs), parseCompactNum(rhs)
            if h and mx and mx > 0 then return h, mx end
        end
        return nil, nil
    end

    local function hasKw(strLow, list)
        if not strLow or strLow == "" then return false end
        for _, kw in ipairs(list) do if strLow:find(kw, 1, true) then return true end end
        return false
    end

    local function hasPatternKw(strLow, list)
        if not strLow or strLow == "" then return false end
        for _, pat in ipairs(list) do
            if pat:sub(1, 1) == "%" then
                if strLow:find(pat) then return true end
            elseif strLow:find(pat, 1, true) then
                return true
            end
        end
        return false
    end

    local function isInteractiveGuiOrButton(inst)
        local cur = inst
        for _ = 1, 3 do
            if not cur or cur == workspace or cur == game then break end
            if cur:IsA("SurfaceGui") or cur:FindFirstChildOfClass("ProximityPrompt") or cur:FindFirstChildOfClass("ClickDetector") then
                return true
            end
            local cn = cur.Name:lower()
            if cn:find("refresh") or cn:find("viewreward") or cn:find("button") or cn:find("sign") or (cn:find("board") and not cur:IsA("BillboardGui") and not cn:find("billboard")) or cn:find("prompt") then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function isPetModel(obj)
        local nLow = obj.Name:lower()
        if hasPatternKw(nLow, PET_SKIP_KW) then return true end
        if obj:GetAttribute("PetOwner") ~= nil or obj:GetAttribute("Owner") ~= nil then return true end
        for _, fn in ipairs({"Owner", "owner", "PetOwner", "petOwner"}) do
            local v = obj:FindFirstChild(fn)
            if v and v:IsA("ValueBase") then return true end
        end
        local cur = obj.Parent
        for _ = 1, 3 do
            if not cur or cur == workspace then break end
            local pl = cur.Name:lower()
            if pl == "pets" or pl == "pet" or hasPatternKw(pl, PET_SKIP_KW) then return true end
            cur = cur.Parent
        end
        return false
    end

    local function hasArenaOrBossAncestor(obj)
        local cur = obj.Parent
        local firstCont = nil
        for _ = 1, 5 do
            if not cur or cur == workspace or cur == game then break end
            local pl = cur.Name:lower()
            if pl:find("arena", 1, true) or hasKw(pl, BOSS_FOLDER_KW) then
                if not firstCont then firstCont = cur end
            end
            cur = cur.Parent
        end
        return (firstCont ~= nil), firstCont
    end

    local function hasLimbAnatomy(model)
        local hasHead = (model:FindFirstChild("Head", true) ~= nil)
        local hasCore = (model:FindFirstChild("HumanoidRootPart", true) ~= nil)
            or (model:FindFirstChild("UpperTorso", true) ~= nil)
            or (model:FindFirstChild("Torso", true) ~= nil)
        return hasHead and hasCore
    end

    local function hasBossEventTag(model)
        if not (CollectionService and model) then return false end
        local okT, hasT = pcall(CollectionService.HasTag, CollectionService, model, "BossEventBoss")
        return okT and hasT == true
    end

    local function isGenericOrPropModel(model)
        if not model then return true end
        local nl = model.Name:lower()
        if nl == "model" or nl == "part" or nl == "folder" or nl == "map" or nl == "base" then
            return true
        end
        if hasPatternKw(nl, STRICT_PROP_SKIP_KW) and not hasKw(nl, BOSS_TITLE_KW) then
            return true
        end
        return false
    end

    local function isRealBossEventModel(model)
        if not model then return false end
        if hasBossEventTag(model) or model:FindFirstChild("BossDamageHitbox") ~= nil or getBossEventModelMeta(model.Name) ~= nil then
            return true
        end
        if isGenericOrPropModel(model) or EXACT_SKIP_MODELS[model.Name:lower()] then
            return false
        end
        local hasRig = (model:FindFirstChildOfClass("Humanoid") ~= nil)
            or (model:FindFirstChildOfClass("AnimationController") ~= nil)
            or hasLimbAnatomy(model)
        if hasRig and model:FindFirstChild("BossDamageHitbox", true) ~= nil then
            return true
        end
        return false
    end

    local function isExcludedModel(obj)
        if not obj or not obj:IsA("Model") or obj == Player.Character or Players:GetPlayerFromCharacter(obj) then
            return true
        end
        local cachedEx = excludedModelCache[obj]
        if cachedEx ~= nil then return cachedEx end
        if isPetModel(obj) then
            excludedModelCache[obj] = true
            return true
        end

        local nLow = obj.Name:lower()
        local hasEventTag = hasBossEventTag(obj)
        local hasDirectHitbox = (obj:FindFirstChild("BossDamageHitbox") ~= nil)
        if EXACT_SKIP_MODELS[nLow] and not hasEventTag and obj:GetAttribute("IsBoss") ~= true and obj:GetAttribute("Boss") ~= true then
            excludedModelCache[obj] = true
            return true
        end
        if isGenericOrPropModel(obj) and not hasEventTag and not hasDirectHitbox then
            excludedModelCache[obj] = true
            return true
        end

        local inBossArena = hasArenaOrBossAncestor(obj)
        local isRealEventBoss = hasEventTag or hasDirectHitbox
            or (inBossArena and obj:FindFirstChild("BossDamageHitbox", true) ~= nil)
        local isExplicitBossAttr = isRealEventBoss or (obj:GetAttribute("IsBoss") == true) or (obj:GetAttribute("Boss") == true)
        local ownTitleBoss = hasKw(nLow, BOSS_TITLE_KW) or isExplicitBossAttr

        if (nLow:find("arena", 1, true) or nLow:find("gym", 1, true)) and not (hasEventTag or hasDirectHitbox or hasKw(nLow, BOSS_TITLE_KW)) then
            excludedModelCache[obj] = true
            return true
        end
        if nLow:find("arena", 1, true) and (obj:FindFirstChildWhichIsA("Model") ~= nil) and not isRealEventBoss then
            excludedModelCache[obj] = true
            return true
        end

        inBossArena = inBossArena or isRealEventBoss
        local hasCreatureRig = hasEventTag or hasDirectHitbox
            or (obj:FindFirstChildOfClass("Humanoid") ~= nil)
            or (obj:FindFirstChildOfClass("AnimationController") ~= nil)
            or (obj:FindFirstChildWhichIsA("Humanoid", true) ~= nil)
            or (obj:FindFirstChildWhichIsA("AnimationController", true) ~= nil)
            or hasLimbAnatomy(obj)

        if not hasCreatureRig then
            excludedModelCache[obj] = true
            return true
        end

        if hasPatternKw(nLow, SCENERY_ONLY_SKIP_KW) and not (ownTitleBoss or (inBossArena and hasCreatureRig)) then
            excludedModelCache[obj] = true
            return true
        end

        if not isRealEventBoss and not ownTitleBoss and (obj:FindFirstChildWhichIsA("ProximityPrompt", true) or obj:FindFirstChildWhichIsA("ClickDetector", true)) then
            excludedModelCache[obj] = true
            return true
        end

        local rigChildCount = 0
        for _, ch in ipairs(obj:GetChildren()) do
            if ch:IsA("Model") and (ch:FindFirstChildOfClass("Humanoid") or ch:FindFirstChildOfClass("AnimationController") or hasLimbAnatomy(ch)) then
                rigChildCount += 1
                if rigChildCount >= 2 then
                    excludedModelCache[obj] = true
                    return true
                end
            end
        end

        local cur = obj.Parent
        for _ = 1, 4 do
            if not cur or cur == workspace or cur == game then break end
            local ancLow = cur.Name:lower()
            if ancLow:find("gym", 1, true) and ancLow ~= "gyms" and ancLow ~= "gymsfolder" then
                if not ownTitleBoss and not inBossArena then
                    excludedModelCache[obj] = true
                    return true
                end
            end
            if not ownTitleBoss and not inBossArena then
                if ancLow == "npcs" or ancLow == "npc" or hasKw(ancLow, ANCESTOR_SKIP_KW) then
                    excludedModelCache[obj] = true
                    return true
                end
            end
            cur = cur.Parent
        end
        excludedModelCache[obj] = false
        return false
    end

    local function getModelBodyStats(model)
        local now = M.clock()
        local cached = cachedBodyStats[model]
        local ttl = (Config.AutoKillBoss and BossEngine.currentBossModel == model) and 15.0 or 12.0
        if cached and (now - cached.t < ttl) then
            return cached.res
        end

        local dmgHb = model:FindFirstChild("BossDamageHitbox", true)
        local anchorPos = (dmgHb and dmgHb:IsA("BasePart")) and dmgHb.Position or nil

        local bodyParts = {}
        local sumX, sumY, sumZ, visCount, realVisCount = 0, 0, 0, 0, 0
        local rSumX, rSumY, rSumZ = 0, 0, 0
        local minY, maxY = 9e9, -9e9
        local minX, maxX, minZ, maxZ = 9e9, -9e9, 9e9, -9e9

        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") and not isInteractiveGuiOrButton(d) then
                local isFloorPlate = (d.Size.X > 65 and d.Size.Z > 65 and d.Size.Y < 8)
                local dl = d.Name:lower()
                local isBossDmgHb = (dl == "bossdamagehitbox")
                local nearAnchor = (not anchorPos) or isBossDmgHb or ((d.Position - anchorPos).Magnitude <= 110)
                if not isFloorPlate and nearAnchor and (isBossDmgHb or not (dl:find("hitbox") and d.Transparency >= 0.98)) then
                    bodyParts[#bodyParts + 1] = d
                    local isActuallyVisible = (d.Transparency < 0.90) and (d.Size.Magnitude > 0.1)
                    if isActuallyVisible then
                        rSumX += d.Position.X; rSumY += d.Position.Y; rSumZ += d.Position.Z
                        realVisCount += 1
                    end
                    if isActuallyVisible or isBossDmgHb or dl == "humanoidrootpart" or dl == "head" or dl == "uppertorso" or dl == "torso" then
                        local p = d.Position
                        local hbOrig = BossEngine.hitboxBackup[d]
                        local hs = ((hbOrig and hbOrig.Size) or d.Size) * 0.5
                        sumX += p.X; sumY += p.Y; sumZ += p.Z; visCount += 1
                        if p.Y - hs.Y < minY then minY = p.Y - hs.Y end
                        if p.Y + hs.Y > maxY then maxY = p.Y + hs.Y end
                        if p.X - hs.X < minX then minX = p.X - hs.X end
                        if p.X + hs.X > maxX then maxX = p.X + hs.X end
                        if p.Z - hs.Z < minZ then minZ = p.Z - hs.Z end
                        if p.Z + hs.Z > maxZ then maxZ = p.Z + hs.Z end
                    end
                end
            end
        end

        if visCount == 0 then
            local fb = dmgHb or model:FindFirstChild("Hitbox", true)
                or model:FindFirstChild("HumanoidRootPart", true) or model.PrimaryPart
            if fb and fb:IsA("BasePart") and not isInteractiveGuiOrButton(fb) then
                bodyParts[#bodyParts + 1] = fb
                local p, hs = fb.Position, fb.Size * 0.5
                sumX, sumY, sumZ, visCount = p.X, p.Y, p.Z, 1
                minY, maxY = p.Y - hs.Y, p.Y + hs.Y
                minX, maxX = p.X - hs.X, p.X + hs.X
                minZ, maxZ = p.Z - hs.Z, p.Z + hs.Z
            end
        end

        local res
        if visCount == 0 then
            res = {valid = false, visCount = 0, realVisCount = 0, height = 0, maxSpan = 0, center = Vector3.zero, maxY = -9e9, parts = bodyParts}
        else
            local center = (realVisCount > 0)
                and Vector3.new(rSumX / realVisCount, rSumY / realVisCount, rSumZ / realVisCount)
                or (anchorPos or Vector3.new(sumX / visCount, sumY / visCount, sumZ / visCount))
            local height = M.max(0, maxY - minY)
            local maxSpan = M.max(height, M.max(maxX - minX, maxZ - minZ))
            res = {
                valid = (maxY > -150) and (visCount >= 1),
                visCount = visCount,
                realVisCount = realVisCount,
                height = height,
                maxSpan = maxSpan,
                center = center,
                maxY = maxY,
                parts = bodyParts,
            }
        end
        cachedBodyStats[model] = {res = res, t = now}
        return res
    end

    local function resolveBossParts(model)
        local stats = getModelBodyStats(model)
        local dmgHb = model:FindFirstChild("BossDamageHitbox", true)
        local anchor = (dmgHb and dmgHb:IsA("BasePart")) and dmgHb.Position or stats.center
        local candHrp = model:FindFirstChild("HumanoidRootPart", true) or model:FindFirstChild("UpperTorso", true)
            or model:FindFirstChild("Torso", true) or dmgHb or model.PrimaryPart or model:FindFirstChild("Hitbox", true)
        local candHead = model:FindFirstChild("Head", true) or model:FindFirstChild("UpperTorso", true) or dmgHb

        local function isNearBody(p)
            if not (p and p:IsA("BasePart") and p.Parent) or isInteractiveGuiOrButton(p) then return false end
            if p == dmgHb or not stats.valid then return true end
            local limit = M.max(36, stats.maxSpan * 0.90)
            if (p.Position - anchor).Magnitude > limit then return false end
            if stats.realVisCount > 0 and (p.Position - stats.center).Magnitude > M.max(40, stats.maxSpan * 0.95) then return false end
            return true
        end

        local hrp = isNearBody(candHrp) and candHrp or (dmgHb and dmgHb:IsA("BasePart") and dmgHb or nil)
        local head = isNearBody(candHead) and candHead or nil

        if not hrp or not head then
            local bestCenterDist, bestTopY = 9e9, -9e9
            for _, d in ipairs(stats.parts) do
                local dl = d.Name:lower()
                if isNearBody(d) and (d.Transparency < 0.90 or dl == "humanoidrootpart" or dl == "hitbox" or dl == "bossdamagehitbox") then
                    local distC = (d.Position - anchor).Magnitude
                    if not hrp and distC < bestCenterDist then
                        bestCenterDist = distC; hrp = d
                    end
                    local topY = d.Position.Y + (d.Size.Y * 0.5)
                    if not head and d.Transparency < 0.90 and topY > bestTopY then
                        bestTopY = topY; head = d
                    end
                end
            end
        end

        if not hrp then hrp = dmgHb or head end
        if not head then head = hrp end
        return hrp, head, stats
    end

    local HP_CUR_NAMES = {health = true, hp = true, bosshp = true, bosshealth = true, currenthp = true, currenthealth = true, life = true}
    local HP_MAX_NAMES = {maxhealth = true, maxhp = true, maxbosshp = true, maxbosshealth = true, maxlife = true}

    local function readSafeNumValue(valObj, allowUnparented)
        if not (valObj and (allowUnparented or valObj.Parent) and valObj:IsA("ValueBase")) then return nil end
        local ok, raw = pcall(function() return valObj.Value end)
        if not ok then return nil end
        return tonumber(raw)
    end

    local function readContainerHpValues(container)
        if not container then return 0, 0 end
        local curVal, maxVal = nil, nil
        for _, d in ipairs(container:GetChildren()) do
            if d:IsA("ValueBase") and readSafeNumValue(d) then
                local dl = d.Name:lower()
                if HP_CUR_NAMES[dl] then curVal = curVal or d
                elseif HP_MAX_NAMES[dl] then maxVal = maxVal or d end
            end
        end
        local hv = readSafeNumValue(curVal)
        if hv then
            local mx = readSafeNumValue(maxVal) or hv
            if mx > 0 then return hv, mx end
        end
        local cKey, mKey = nil, nil
        for ak, av in pairs(container:GetAttributes()) do
            if tonumber(av) then
                local al = tostring(ak):lower()
                if HP_CUR_NAMES[al] then cKey = ak
                elseif HP_MAX_NAMES[al] then mKey = ak end
            end
        end
        if cKey then
            local hv = tonumber(container:GetAttribute(cKey)) or 0
            local mx = (mKey and tonumber(container:GetAttribute(mKey))) or hv
            if mx > 0 then return hv, mx end
        end
        return 0, 0
    end

    local function scanPlayerGuiBossBars()
        local now = M.clock()
        if cachedGuiBarLbl and cachedGuiBarLbl.Parent and cachedGuiBarLbl.Visible then
            local hv, mx = parseHpFractionText(cachedGuiBarLbl.Text)
            if hv and mx and mx >= 500 then
                cachedGuiBarHp = hv; cachedGuiBarMax = mx
                return hv, mx
            end
            cachedGuiBarLbl = nil
        end
        if (now - lastGuiBarScan) < 4.0 then
            return cachedGuiBarHp, cachedGuiBarMax
        end
        lastGuiBarScan = now; cachedGuiBarHp = 0; cachedGuiBarMax = 0

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return 0, 0 end
        local bestScore, bestHp, bestMax, bestLbl = -1, 0, 0, nil
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Enabled and gui ~= Runtime.UI.GUI and gui ~= Runtime.UI.ToggleGui and gui.Name ~= "Chat" and gui.Name ~= "TouchGui" then
                local gl = gui.Name:lower()
                if not (gl:find("shop") or gl:find("store") or gl:find("inventory") or gl:find("pet") or gl:find("wheel")) then
                    for _, d in ipairs(gui:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Visible and d.Text and d.Text ~= "" and #d.Text <= 48 then
                            local hv, mx = parseHpFractionText(d.Text)
                            if hv and mx and mx >= 500 then
                                local ctxParts = {gl, d.Name:lower()}
                                local p = d.Parent
                                for _ = 1, 3 do
                                    if not p or p == gui then break end
                                    ctxParts[#ctxParts + 1] = p.Name:lower()
                                    p = p.Parent
                                end
                                local ctx = table.concat(ctxParts, " ")
                                local hasBossCtx = ctx:find("boss") or ctx:find("golem") or ctx:find("hp") or ctx:find("health")
                                local isInTopBand = (d.AbsolutePosition.Y <= 220)
                                if hasBossCtx or isInTopBand then
                                    local score = (hasBossCtx and 10 or 0) + (ctx:find("boss") and 20 or 0) + (isInTopBand and 4 or 0)
                                    if score > bestScore then
                                        bestScore = score; bestHp = hv; bestMax = mx; bestLbl = d
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        cachedGuiBarLbl = bestLbl; cachedGuiBarHp = bestHp; cachedGuiBarMax = bestMax
        return bestHp, bestMax
    end

    local function readExternalArenaHp(arenaModel)
        local wsHp = tonumber(workspace:GetAttribute("BossHealth"))
        if wsHp ~= nil then
            local wsMax = tonumber(workspace:GetAttribute("BossMaxHealth")) or wsHp
            if wsMax > 0 then return wsHp, wsMax end
        end

        local hv, mx = readContainerHpValues(arenaModel)
        if mx > 0 then return hv, mx end

        local scanList = {}
        if arenaModel then scanList[#scanList + 1] = arenaModel end
        for _, fn in ipairs({"BossHealth", "CurrentBoss", "ActiveBoss", "BossInfo", "BossData"}) do
            local rObj = ReplicatedStorage:FindFirstChild(fn)
            if rObj then
                local rhv, rmx = readContainerHpValues(rObj)
                if rmx > 0 then return rhv, rmx end
                scanList[#scanList + 1] = rObj
            end
        end
        for _, container in ipairs(scanList) do
            for _, d in ipairs(container:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text and d.Text ~= "" and not d:IsDescendantOf(Player.Character or game) and not isInteractiveGuiOrButton(d) then
                    local thv, tmx = parseHpFractionText(d.Text)
                    if thv and tmx and tmx >= 500 then return thv, tmx end
                end
            end
        end
        return scanPlayerGuiBossBars()
    end

    local function hasActiveBossRigSignal(model, bodyStats, hum)
        if not (bodyStats and bodyStats.valid and bodyStats.maxY > -150) then return false end
        if isRealBossEventModel(model) then return true end
        if hum and hum.Health > 0 then return true end
        local ac = model:FindFirstChildWhichIsA("AnimationController", true)
        local animator = ac and ac:FindFirstChildWhichIsA("Animator", true)
        if animator then
            local okT, tracks = pcall(animator.GetPlayingAnimationTracks, animator)
            if okT and tracks and #tracks > 0 then return true end
        end
        if model:GetAttribute("IsBoss") == true or model:GetAttribute("Boss") == true then return true end
        local inArena, arenaCont = hasArenaOrBossAncestor(model)
        if inArena and arenaCont and bodyStats.height >= 6.5 and bodyStats.visCount >= 3 and hasLimbAnatomy(model) then
            return true
        end
        local nl = model.Name:lower()
        if hasKw(nl, BOSS_TITLE_KW) and bodyStats.height >= 7.0 and bodyStats.visCount >= 3 and hasLimbAnatomy(model) then
            return true
        end
        return false
    end

    local function readBossHealth(model, bodyStats, allowUnparented)
        if not (model and (allowUnparented or model.Parent)) then return nil, 0, 0, false end

        local ref = cachedBossHpRef[model]
        if ref then
            if ref.kind == "hum" and ref.hum and (allowUnparented or ref.hum.Parent) and ref.hum.MaxHealth > 250 then
                return ref.hum, ref.hum.Health, ref.hum.MaxHealth, false
            elseif ref.kind == "val" and ref.cur and (allowUnparented or ref.cur.Parent) then
                local hv = readSafeNumValue(ref.cur, allowUnparented) or 0
                local mx = (ref.max and (allowUnparented or ref.max.Parent) and readSafeNumValue(ref.max, allowUnparented)) or ref.lastMax or hv
                if mx > 0 then
                    ref.lastMax = mx
                    return ref.hum, hv, mx, false
                end
            elseif ref.kind == "attr" and ref.host and (allowUnparented or ref.host.Parent) then
                local hv = tonumber(ref.host:GetAttribute(ref.curKey)) or 0
                local mx = (ref.maxKey and tonumber(ref.host:GetAttribute(ref.maxKey))) or ref.lastMax or hv
                if mx > 0 then
                    ref.lastMax = mx
                    return ref.hum, hv, mx, false
                end
            elseif ref.kind == "wsAttr" then
                local hv = tonumber(workspace:GetAttribute("BossHealth"))
                if hv ~= nil then
                    local mx = tonumber(workspace:GetAttribute("BossMaxHealth")) or ref.lastMax or hv
                    if mx > 0 then
                        ref.lastMax = mx
                        return ref.hum, hv, mx, false
                    end
                end
            elseif ref.kind == "lbl" and ref.lbl and (allowUnparented or ref.lbl.Parent) then
                local hv, mx = parseHpFractionText(ref.lbl.Text)
                if hv and mx and mx > 0 then return ref.hum, hv, mx, false end
            end
            cachedBossHpRef[model] = nil
        end

        local hum = model:FindFirstChildOfClass("Humanoid") or model:FindFirstChildWhichIsA("Humanoid", true)

        local statsBox = model:FindFirstChild("stats") or model:FindFirstChild("Stats")
        if statsBox then
            local sCur, sMax = nil, nil
            for _, d in ipairs(statsBox:GetChildren()) do
                if d:IsA("ValueBase") and readSafeNumValue(d, allowUnparented) then
                    local dl = d.Name:lower()
                    if HP_CUR_NAMES[dl] then sCur = sCur or d
                    elseif HP_MAX_NAMES[dl] then sMax = sMax or d end
                end
            end
            local sHv = readSafeNumValue(sCur, allowUnparented)
            if sHv ~= nil then
                local sMx = readSafeNumValue(sMax, allowUnparented) or sHv
                if sMx > 0 and (not hum or sMx > hum.MaxHealth or hum.MaxHealth <= 250) then
                    cachedBossHpRef[model] = {kind = "val", hum = hum, cur = sCur, max = sMax, lastMax = sMx}
                    return hum, sHv, sMx, false
                end
            end
            local scHv, scMx = readContainerHpValues(statsBox)
            if scMx > 0 and (not hum or scMx > hum.MaxHealth or hum.MaxHealth <= 250) then
                return hum, scHv, scMx, false
            end
        end

        local curVal, maxVal = nil, nil
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("ValueBase") and readSafeNumValue(d, allowUnparented) then
                local dl = d.Name:lower()
                if HP_CUR_NAMES[dl] then curVal = curVal or d
                elseif HP_MAX_NAMES[dl] then maxVal = maxVal or d end
            end
        end
        local hvVal = readSafeNumValue(curVal, allowUnparented)
        if hvVal then
            local mx = readSafeNumValue(maxVal, allowUnparented) or hvVal
            if mx > 0 and (not hum or mx > hum.MaxHealth or hum.MaxHealth <= 250) then
                cachedBossHpRef[model] = {kind = "val", hum = hum, cur = curVal, max = maxVal, lastMax = mx}
                return hum, hvVal, mx, false
            end
        end

        local hpHosts = {model}
        local hR = model:FindFirstChild("HumanoidRootPart", true)
        local hH = model:FindFirstChild("Head", true)
        local hD = model:FindFirstChild("BossDamageHitbox", true)
        if hD then hpHosts[#hpHosts + 1] = hD end
        if hR then hpHosts[#hpHosts + 1] = hR end
        if hH then hpHosts[#hpHosts + 1] = hH end
        for _, host in ipairs(hpHosts) do
            local cKey, mKey = nil, nil
            for ak, av in pairs(host:GetAttributes()) do
                if tonumber(av) then
                    local al = tostring(ak):lower()
                    if HP_CUR_NAMES[al] then cKey = ak
                    elseif HP_MAX_NAMES[al] then mKey = ak end
                end
            end
            if cKey then
                local hv = tonumber(host:GetAttribute(cKey)) or 0
                local mx = (mKey and tonumber(host:GetAttribute(mKey))) or hv
                if mx > 0 and (not hum or mx > hum.MaxHealth or hum.MaxHealth <= 250) then
                    cachedBossHpRef[model] = {kind = "attr", hum = hum, host = host, curKey = cKey, maxKey = mKey, lastMax = mx}
                    return hum, hv, mx, false
                end
            end
        end

        if isRealBossEventModel(model) then
            local wsHp = tonumber(workspace:GetAttribute("BossHealth"))
            if wsHp ~= nil then
                local wsMax = tonumber(workspace:GetAttribute("BossMaxHealth")) or wsHp
                if wsMax > 0 and (not hum or wsMax > hum.MaxHealth or hum.MaxHealth <= 250) then
                    cachedBossHpRef[model] = {kind = "wsAttr", hum = hum, lastMax = wsMax}
                    return hum, wsHp, wsMax, false
                end
            end
        end

        local function scanBillboardLabelsForHp(container)
            if not container then return nil, 0, 0 end
            for _, d in ipairs(container:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text and d.Text ~= "" and d:FindFirstAncestorOfClass("BillboardGui") and not isInteractiveGuiOrButton(d) then
                    local hv, mx = parseHpFractionText(d.Text)
                    if hv and mx and mx > 0 then return d, hv, mx end
                end
            end
            return nil, 0, 0
        end
        local lbl, hv, mx = scanBillboardLabelsForHp(model)
        if not lbl and Combat.adorneeGuiByModel[model] then
            lbl, hv, mx = scanBillboardLabelsForHp(Combat.adorneeGuiByModel[model])
        end
        if lbl then
            cachedBossHpRef[model] = {kind = "lbl", hum = hum, lbl = lbl}
            return hum, hv, mx, false
        end

        if hum and hum.MaxHealth > 250 then
            cachedBossHpRef[model] = {kind = "hum", hum = hum}
            return hum, hum.Health, hum.MaxHealth, false
        end

        local inArena, arenaCont = hasArenaOrBossAncestor(model)
        local nl = model.Name:lower()
        local hasOwnRig = (model:FindFirstChild("BossDamageHitbox", true) ~= nil)
            or hasBossEventTag(model)
            or ((hum ~= nil or model:FindFirstChildWhichIsA("AnimationController", true) ~= nil) and hasLimbAnatomy(model) and not isGenericOrPropModel(model))
        local isBossCandidateRig = hasOwnRig and (inArena or isRealBossEventModel(model) or hasKw(nl, BOSS_TITLE_KW))
        if isBossCandidateRig then
            local ehv, emx = readExternalArenaHp(arenaCont)
            if emx > 0 and (not hum or emx > hum.MaxHealth) then
                return hum, ehv, emx, false
            end
        end

        if hum and hum.MaxHealth > 0 and hum.Health > 0 then
            return hum, hum.Health, hum.MaxHealth, false
        end

        if hasOwnRig and hasActiveBossRigSignal(model, bodyStats or getModelBodyStats(model), hum) then
            return hum, 1, 1, true
        end

        return hum, 0, 0, false
    end

    local function inferBossColorTier(model)
        local hueBuckets = {}
        local rarityScore = {rare = 0, epic = 0, legendary = 0, mythic = 0}
        local coloredScore, plainScore = 0, 0
        local rainbowSignal = false

        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("UIGradient") then rainbowSignal = true end
            if d:IsA("BasePart") and (tonumber(d.Transparency) or 0) < 0.88 and d.Name ~= "HumanoidRootPart" and d.Name ~= "BossDamageHitbox" then
                local c = d.Color
                if c and c.ToHSV then
                    local h, s, v = c:ToHSV()
                    local isNeon = (d.Material == Enum.Material.Neon)
                    local weight = isNeon and 5 or 1
                    if s >= 0.28 and v >= 0.16 then
                        coloredScore += weight
                        if (isNeon or s >= 0.45) and v >= 0.30 then
                            hueBuckets[M.floor(h * 8)] = true
                        end
                        -- Mythic = fiery red/lava-orange, Legendary = gold/yellow, Rare = cyan/blue, Epic = purple/magenta
                        if h <= 0.095 or h >= 0.90 then rarityScore.mythic += weight
                        elseif h <= 0.22 then rarityScore.legendary += weight
                        elseif h >= 0.45 and h <= 0.72 then rarityScore.rare += weight
                        elseif h > 0.72 and h < 0.90 then rarityScore.epic += weight end
                    else
                        plainScore += 1
                    end
                end
            end
        end

        local distinctCount = 0
        for _ in pairs(hueBuckets) do distinctCount += 1 end
        if rainbowSignal or distinctCount >= 3 then return "rainbow" end

        local bestTier, bestVal = nil, 0
        for tName, sc in pairs(rarityScore) do
            if sc > bestVal then bestVal = sc; bestTier = tName end
        end
        -- Common Boss is plain grey/silver stone (very little saturated rarity color compared to plain body parts!)
        if bestVal >= 4 and coloredScore >= (plainScore * 0.18) then
            return bestTier
        end
        if plainScore > 0 or coloredScore > 0 then
            return "common"
        end
        return nil
    end

    local function readExternalBossTierMeta()
        local now = M.clock()
        if (now - lastExtMetaScan < 5.0) and cachedExtMeta ~= "" then
            return cachedExtMeta
        end
        local tierParts = {}
        local metaNames = {"CurrentBoss", "ActiveBoss", "BossInfo", "BossData", "BossState", "BossArena"}
        for _, root in ipairs({ReplicatedStorage, workspace}) do
            for _, mName in ipairs(metaNames) do
                local inst = root:FindFirstChild(mName)
                if inst then
                    for ak, av in pairs(inst:GetAttributes()) do
                        local kl = tostring(ak):lower()
                        if type(av) == "string" and av ~= "" and (kl:find("rarity") or kl:find("tier") or kl:find("name") or kl:find("boss")) then
                            tierParts[#tierParts + 1] = av:lower()
                        end
                    end
                    for _, ch in ipairs(inst:GetChildren()) do
                        if ch:IsA("StringValue") and ch.Value ~= "" then
                            local cl = ch.Name:lower()
                            if cl:find("rarity") or cl:find("tier") or cl:find("name") or cl:find("boss") or cl:find("type") then
                                tierParts[#tierParts + 1] = ch.Value:lower()
                            end
                        end
                    end
                end
            end
        end
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if pGui then
            for _, gui in ipairs(pGui:GetChildren()) do
                if gui:IsA("ScreenGui") and gui.Enabled and gui ~= Runtime.UI.GUI and gui ~= Runtime.UI.ToggleGui then
                    local gl = gui.Name:lower()
                    if gl:find("boss") then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Visible and d.Text and #d.Text <= 60 then
                                local pl = d.Text:gsub("<[^>]+>", " "):lower()
                                if hasKw(pl, EXPLICIT_TIER_KW) and not pl:find("chance") then
                                    tierParts[#tierParts + 1] = pl
                                end
                            end
                        end
                    end
                end
            end
        end
        local joined = table.concat(tierParts, " | ")
        lastExtMetaScan = now; cachedExtMeta = joined
        return joined
    end

    local function detectTierWord(tagStr)
        for _, kw in ipairs({"common", "rare", "epic", "legendary", "mythic", "rainbow", "admin"}) do
            if tagStr:find(kw, 1, true) then return kw:sub(1, 1):upper() .. kw:sub(2) end
        end
        return nil
    end

    local function buildBossSearchTag(model, hum)
        local now = M.clock()
        local cached = cachedBossTags[model]
        local ttl = (Config.AutoKillBoss and BossEngine.currentBossModel == model) and 15.0 or 12.0
        if cached and (now - cached.t < ttl) then
            return cached.tag, cached.hasFractionBar, cached.tierWord, cached.ancBossCont
        end

        local parts = {model.Name:lower()}
        local ancBossCont = false
        local p = model.Parent
        for _ = 1, 5 do
            if not p or p == workspace or p == game then break end
            local pLow = p.Name:lower()
            if pLow:find("arena", 1, true) or hasKw(pLow, BOSS_FOLDER_KW) then ancBossCont = true end
            if pLow ~= "map" and pLow ~= "world" and pLow ~= "arenas" and pLow ~= "gyms" and pLow ~= "gymsfolder" and pLow ~= "events" then
                parts[#parts + 1] = pLow
            end
            p = p.Parent
        end
        local cfgMeta = getBossEventModelMeta(model.Name)
        pcall(function()
            local dn = hum and hum.DisplayName
            if type(dn) == "string" and dn ~= "" then
                parts[#parts + 1] = dn:lower()
            end
            for ak, av in pairs(model:GetAttributes()) do
                local akl = tostring(ak):lower()
                if type(av) == "string" and av ~= "" then
                    parts[#parts + 1] = (akl .. " " .. av:lower())
                elseif type(av) == "number" and (akl == "bossrarityindex" or akl == "rarityindex" or akl == "rarity") then
                    local rWord = RARITY_INDEX_NAMES[M.floor(av)]
                    if rWord then parts[#parts + 1] = rWord end
                elseif av == true and akl:find("boss") then
                    parts[#parts + 1] = akl
                end
            end
            local ownTagSoFar = table.concat(parts, " | ")
            if not hasKw(ownTagSoFar, EXPLICIT_TIER_KW) then
                local wsRarIdx = tonumber(workspace:GetAttribute("BossRarityIndex"))
                local wsDisp = workspace:GetAttribute("BossDisplayName")
                if wsRarIdx and RARITY_INDEX_NAMES[M.floor(wsRarIdx)] then
                    parts[#parts + 1] = RARITY_INDEX_NAMES[M.floor(wsRarIdx)]
                end
                if type(wsDisp) == "string" and wsDisp ~= "" then
                    parts[#parts + 1] = wsDisp:lower()
                end
            end
            if cfgMeta and not hasKw(table.concat(parts, " | "), EXPLICIT_TIER_KW) then
                parts[#parts + 1] = cfgMeta
            end
        end)

        local hasFractionBar = false
        local function extractBillboardOnly(root)
            if not root then return end
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("StringValue") and d.Value ~= "" then
                    parts[#parts + 1] = (d.Name .. " " .. d.Value:lower()):lower()
                elseif d:IsA("TextLabel") and d.Text ~= "" and d:FindFirstAncestorOfClass("BillboardGui") and not isInteractiveGuiOrButton(d) then
                    local plain = d.Text:gsub("<[^>]+>", " ")
                    local low = plain:lower():gsub("%s+", " ")
                    if #low <= 96 then parts[#parts + 1] = low end
                    if parseHpFractionText(plain) ~= nil then hasFractionBar = true end
                end
            end
        end
        extractBillboardOnly(model)
        if Combat.adorneeGuiByModel[model] then
            extractBillboardOnly(Combat.adorneeGuiByModel[model])
        end

        local baseTag = table.concat(parts, " | ")
        if not hasKw(baseTag, EXPLICIT_TIER_KW) then
            local arenaSignTier = nil
            pcall(function()
                local refP = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart", true) or model:FindFirstChildWhichIsA("BasePart", true)
                if refP then
                    local bp = refP.Position
                    local scanHost = (model.Parent and model.Parent ~= workspace) and model.Parent or workspace
                    for _, d in ipairs(scanHost:GetDescendants()) do
                        if d:IsA("BillboardGui") and d.Parent and d.Parent:IsA("BasePart") and (d.Parent.Position - bp).Magnitude <= 140 then
                            for _, lbl in ipairs(d:GetDescendants()) do
                                if lbl:IsA("TextLabel") and lbl.Visible and lbl.Text and #lbl.Text <= 40 then
                                    local tl = lbl.Text:gsub("<[^>]+>", " "):lower():gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
                                    if not tl:find("spawn rate", 1, true) and not tl:find("click", 1, true) and not tl:find("chance", 1, true) then
                                        for _, tw in ipairs({"common boss", "rare boss", "epic boss", "legendary boss", "mythic boss", "rainbow boss"}) do
                                            if tl == tw or tl:find(tw, 1, true) then
                                                arenaSignTier = tw
                                                break
                                            end
                                        end
                                    end
                                end
                                if arenaSignTier then break end
                            end
                        end
                        if arenaSignTier then break end
                    end
                end
            end)
            if arenaSignTier then
                parts[#parts + 1] = arenaSignTier
            else
                local extMeta = readExternalBossTierMeta()
                if extMeta ~= "" and hasKw(extMeta, EXPLICIT_TIER_KW) then
                    parts[#parts + 1] = extMeta
                else
                    local inferred = inferBossColorTier(model)
                    if inferred then parts[#parts + 1] = inferred end
                end
            end
        end

        local tag = table.concat(parts, " | ")
        local tierWord = detectTierWord(tag)
        cachedBossTags[model] = {tag = tag, hasFractionBar = hasFractionBar, tierWord = tierWord, ancBossCont = ancBossCont, t = now}
        return tag, hasFractionBar, tierWord, ancBossCont
    end

    local function isConfirmedBossModel(model, hum, maxHp, hrp, tag, hasFractionBar, inBossCont, bodyStats)
        if not (bodyStats and bodyStats.valid) then return false end
        if isGenericOrPropModel(model) and not hasBossEventTag(model) and model:FindFirstChild("BossDamageHitbox") == nil then
            return false
        end
        local hasDamageHitbox = (model:FindFirstChild("BossDamageHitbox", true) ~= nil)
        if (hasDamageHitbox or hasBossEventTag(model)) and maxHp > 0 then
            return true
        end
        local hasCreatureRig = (hum ~= nil)
            or (model:FindFirstChildWhichIsA("AnimationController", true) ~= nil)
            or hasLimbAnatomy(model)
            or hasDamageHitbox
        if not hasCreatureRig then
            return false
        end
        if hasKw(tag, BOSS_TITLE_KW) then return true end
        if model:GetAttribute("IsBoss") == true or model:GetAttribute("Boss") == true then return true end
        if inBossCont and (hasCreatureRig or maxHp >= 150) then
            return true
        end
        if CollectionService then
            for _, tName in ipairs(BOSS_CS_TAGS) do
                local okT, hasT = pcall(CollectionService.HasTag, CollectionService, model, tName)
                if okT and hasT then return true end
            end
        end
        local p = model.Parent
        if p and p ~= workspace and hasKw(p.Name:lower(), BOSS_FOLDER_KW) then
            return true
        end
        local hasTier = hasKw(tag, BOSS_TIER_KW)
        local isLargeBody = bodyStats.height >= 5.5 or (hrp and (hrp.Size.Y >= 3.2 or hrp.Size.X >= 3.0))
        if hasTier and (hasFractionBar or maxHp >= 150 or isLargeBody) then
            return true
        end
        if hasFractionBar and maxHp >= 500 then
            return true
        end
        return false
    end

    local function getBossHitParts(model, head, hrp, bodyStats)
        local cached = cachedBossHitParts[model]
        if cached and #cached > 0 then
            for i = #cached, 1, -1 do
                if not (cached[i] and cached[i].Parent) then table.remove(cached, i) end
            end
            if #cached > 0 then return cached end
        end
        local list, seenP = {}, {}
        local function addP(p)
            if p and p:IsA("BasePart") and not seenP[p] and not isInteractiveGuiOrButton(p) then
                seenP[p] = true
                list[#list + 1] = p
            end
        end
        addP(model:FindFirstChild("BossDamageHitbox", true))
        addP(model:FindFirstChild("Hitbox", true))
        addP(head); addP(hrp)
        for _, pn in ipairs({"BossDamageHitbox", "Hitbox", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart", "Head"}) do
            addP(model:FindFirstChild(pn, true))
        end
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then
                local nl = d.Name:lower()
                if nl:find("hitbox") or nl == "head" or nl:find("torso") or nl:find("core")
                    or d:FindFirstChildOfClass("TouchTransmitter") then
                    addP(d)
                end
            end
        end
        if #list == 0 and bodyStats and bodyStats.parts then
            for i = 1, M.min(#bodyStats.parts, 6) do addP(bodyStats.parts[i]) end
        end
        cachedBossHitParts[model] = list
        return list
    end

    local function modelHasHpSignal(model)
        if not (model and model:IsA("Model")) then return false end
        if isRealBossEventModel(model) then return true end
        if isGenericOrPropModel(model) then return false end
        if model:FindFirstChildOfClass("Humanoid") or model:FindFirstChildWhichIsA("Humanoid", true) or model:FindFirstChildWhichIsA("AnimationController", true) then
            return true
        end
        local nl = model.Name:lower()
        if hasKw(nl, BOSS_TITLE_KW) and hasLimbAnatomy(model) then return true end
        if model:GetAttribute("IsBoss") == true or model:GetAttribute("Boss") == true then return true end
        local statsFolder = model:FindFirstChild("stats") or model:FindFirstChild("Stats")
        if statsFolder then
            for _, sv in ipairs(statsFolder:GetChildren()) do
                if sv:IsA("ValueBase") and (HP_CUR_NAMES[sv.Name:lower()] or HP_MAX_NAMES[sv.Name:lower()]) then return true end
            end
            if statsFolder:GetAttribute("Health") ~= nil or statsFolder:GetAttribute("MaxHealth") ~= nil then return true end
        end
        if hasLimbAnatomy(model) then return true end
        for _, d in ipairs(model:GetChildren()) do
            if d:IsA("ValueBase") and (HP_CUR_NAMES[d.Name:lower()] or HP_MAX_NAMES[d.Name:lower()]) then return true end
        end
        return false
    end

    function Combat.registerCandidateModel(inst)
        if not (inst and inst.Parent) then return end
        local model = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
        if model then
            local rigAdded = inst:IsA("Humanoid") or inst:IsA("AnimationController") or (inst:IsA("BasePart") and inst.Name == "BossDamageHitbox")
            if rigAdded then
                excludedModelCache[model] = nil
                cachedBodyStats[model] = nil
                cachedBossHitParts[model] = nil
            end
            if (not Combat.candidateBossModels[model] or rigAdded) and not isExcludedModel(model) and modelHasHpSignal(model) then
                Combat.candidateBossModels[model] = true
                Combat.lastTargetScan = 0
                if BossEngine.markPassiveDirty then BossEngine.markPassiveDirty() end
            end
        end
    end

    local function getCachedPunchTool()
        local now = M.clock()
        if Combat.cachedTool and Combat.cachedTool.Parent and (now - Combat.lastToolLookup < 0.6) then return Combat.cachedTool end
        Combat.lastToolLookup = now
        Combat.cachedTool = Remotes.findPunchTool()
        return Combat.cachedTool
    end

    local function cacheCharJoints(char)
        if Combat.char == char and Combat.rigType ~= nil and next(Combat.joints) ~= nil then return end
        Combat.joints = {}; Combat.origC0 = {}
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        Combat.rigType = hum and hum.RigType or Enum.HumanoidRigType.R15
        local function cap(key, partName, motorName)
            local part = char:FindFirstChild(partName)
            local m = part and part:FindFirstChild(motorName)
            if not m then
                for _, d in ipairs(char:GetDescendants()) do
                    if d:IsA("Motor6D") and d.Name == motorName then m = d; break end
                end
            end
            if m and m:IsA("Motor6D") then Combat.joints[key] = m; Combat.origC0[key] = m.C0 end
        end
        if Combat.rigType == Enum.HumanoidRigType.R15 then
            cap("RShoulder","RightUpperArm","RightShoulder"); cap("LShoulder","LeftUpperArm","LeftShoulder")
            cap("RElbow","RightLowerArm","RightElbow"); cap("LElbow","LeftLowerArm","LeftElbow")
            cap("UpperTorso","UpperTorso","Waist")
        else
            cap("RShoulder","Torso","Right Shoulder"); cap("LShoulder","Torso","Left Shoulder")
        end
    end

    local jointsModified = false
    local lastPlayingTrack = nil

    function Combat.restoreJoints()
        for key, m in pairs(Combat.joints) do
            local orig = Combat.origC0[key]
            if m and m.Parent and orig then pcall(function() m.C0 = orig end) end
        end
        jointsModified = false
        Combat.swingProgress = 1
    end

    local function isNativeActionAnimPlaying(hum, desiredSpeed)
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        if not animator then return false end
        local okT, playing = pcall(animator.GetPlayingAnimationTracks, animator)
        if not (okT and playing) then return false end
        local foundAction = false
        for i = 1, #playing do
            local tr = playing[i]
            if tr and tr.IsPlaying then
                local pri = tr.Priority
                local isAction = (pri == Enum.AnimationPriority.Action
                    or pri == Enum.AnimationPriority.Action2
                    or pri == Enum.AnimationPriority.Action3
                    or pri == Enum.AnimationPriority.Action4)
                if isAction then
                    local an = ((tr.Animation and tr.Animation.Name) or tr.Name or ""):lower()
                    if not (an:find("idle", 1, true) or an:find("walk", 1, true) or an:find("run", 1, true)
                        or an:find("jump", 1, true) or an:find("fall", 1, true) or an:find("climb", 1, true)
                        or an:find("swim", 1, true) or an:find("sit", 1, true)) then
                        foundAction = true
                        if desiredSpeed and desiredSpeed > 0 then
                            pcall(tr.AdjustSpeed, tr, desiredSpeed)
                        end
                    end
                end
            end
        end
        return foundAction
    end

    local function ensureAnimsLoaded(char, hum, tool)
        if Combat.char == char and Combat.tool == tool and #Combat.tracks > 0 then return end
        Combat.char = char; Combat.tool = tool; Combat.tracks = {}; Combat.trackIdx = 1; lastPlayingTrack = nil
        cacheCharJoints(char)
        local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
        local seenIds = {}
        local function tryLoad(animObj)
            if not (animObj and animObj:IsA("Animation")) then return end
            local id = animObj.AnimationId
            if not id or id == "" or seenIds[id] then return end
            seenIds[id] = true
            local ok, tr = pcall(function() return animator:LoadAnimation(animObj) end)
            if ok and tr then
                pcall(function() tr.Priority = Enum.AnimationPriority.Action4; tr.Looped = false end)
                table.insert(Combat.tracks, tr)
            end
        end
        if tool then for _, d in ipairs(tool:GetDescendants()) do if d:IsA("Animation") then tryLoad(d) end end end
        if #Combat.tracks == 0 then
            pcall(function()
                for _, d in ipairs(ReplicatedStorage:GetChildren()) do
                    if d:IsA("Animation") then
                        local nl = d.Name:lower()
                        if nl:find("punch") or nl:find("jab") or nl:find("hook") or nl:find("swing") then
                            tryLoad(d); if #Combat.tracks >= 4 then break end
                        end
                    end
                end
            end)
        end
    end

    function Combat.stepKinematics(dt)
        local isPunching = Config.Active and (Config.AutoPunch or (Config.AutoKillBoss and not BossEngine.evadingAOE and not BossEngine.collectingChest))
        local char = Player.Character
        if not isPunching or not char then
            if jointsModified or Combat.swingProgress < 1 then Combat.restoreJoints() end
            return
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not (hum and hum.Health > 0) then
            if jointsModified then Combat.restoreJoints() end
            return
        end
        cacheCharJoints(char)

        -- Anti-Twist Guard: NEVER mutate Motor6D.C0 while a native Roblox punch AnimationTrack is playing!
        -- Stacking C0 rotation on top of Animator Transform twists the right arm backwards.
        local animBoostSpeed = Config.AutoKillBoss and 3.2 or 2.8
        if isNativeActionAnimPlaying(hum, animBoostSpeed) then
            if jointsModified then Combat.restoreJoints() end
            return
        end

        if next(Combat.joints) == nil then return end

        local swingsPerSec = Config.AutoKillBoss and 14.0 or 11.0
        if Combat.swingProgress < 1 then
            Combat.swingProgress = M.min(1, Combat.swingProgress + M.min(dt, 0.05) * swingsPerSec)
        end
        if Combat.swingProgress >= 1 then
            if jointsModified then Combat.restoreJoints() end
            return
        end

        -- Clean symmetric zero-roll boxing jab-cross fallback (only when no native punch AnimationTrack is active)
        local rawPulse = M.sin(M.pi * Combat.swingProgress)
        local ext = rawPulse ^ 0.85
        local armSign = Combat.activeArm
        local j, o = Combat.joints, Combat.origC0
        jointsModified = true

        if Combat.rigType == Enum.HumanoidRigType.R15 then
            if armSign == 1 then
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.new(0, 0.04 * ext, -0.22 * ext) * CFrame.Angles(math.rad(82 * ext), math.rad(8 * ext), 0)
                end
                if j.RElbow and o.RElbow then
                    j.RElbow.C0 = o.RElbow * CFrame.Angles(math.rad(20 * ext * (1 - ext)), 0, 0)
                end
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.Angles(math.rad(24 * ext), 0, 0)
                end
                if j.LElbow and o.LElbow then
                    j.LElbow.C0 = o.LElbow * CFrame.Angles(math.rad(32 * ext), 0, 0)
                end
            else
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.new(0, 0.04 * ext, -0.22 * ext) * CFrame.Angles(math.rad(82 * ext), math.rad(-8 * ext), 0)
                end
                if j.LElbow and o.LElbow then
                    j.LElbow.C0 = o.LElbow * CFrame.Angles(math.rad(20 * ext * (1 - ext)), 0, 0)
                end
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.Angles(math.rad(24 * ext), 0, 0)
                end
                if j.RElbow and o.RElbow then
                    j.RElbow.C0 = o.RElbow * CFrame.Angles(math.rad(32 * ext), 0, 0)
                end
            end
            if j.UpperTorso and o.UpperTorso then
                j.UpperTorso.C0 = o.UpperTorso * CFrame.Angles(math.rad(3 * ext), math.rad(10 * armSign * ext), 0)
            end
        else
            if armSign == 1 then
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.new(0, 0.05 * ext, -0.24 * ext) * CFrame.Angles(0, 0, math.rad(82 * ext))
                end
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.Angles(0, 0, math.rad(-18 * ext))
                end
            else
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.new(0, 0.05 * ext, -0.24 * ext) * CFrame.Angles(0, 0, math.rad(-82 * ext))
                end
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.Angles(0, 0, math.rad(18 * ext))
                end
            end
        end
    end

    local lastAnimPlay = 0
    local function triggerVisualSwing(char, hum, tool, speedVal)
        local now = M.clock()
        local isFast = Config.AutoKillBoss or (speedVal and speedVal > 80)
        local swingsPerSec = isFast and M.clamp(7 + ((speedVal or 180) / 80), 8, 12) or 7.5
        if now - Combat.lastTrackTrigger < (1 / swingsPerSec) then return end
        Combat.lastTrackTrigger = now
        Combat.activeArm = -Combat.activeArm
        Combat.swingProgress = 0.01

        local minAnimGap = isFast and 0.14 or 0.18
        if now - lastAnimPlay < minAnimGap then return end
        lastAnimPlay = now
        ensureAnimsLoaded(char, hum, tool)
        if #Combat.tracks > 0 then
            local tr = Combat.tracks[Combat.trackIdx]
            Combat.trackIdx = (Combat.trackIdx % #Combat.tracks) + 1
            if tr then
                pcall(function()
                    if lastPlayingTrack and lastPlayingTrack ~= tr and lastPlayingTrack.IsPlaying then
                        lastPlayingTrack:Stop(0.05)
                    end
                    local animSpeed = isFast and 3.2 or 2.7
                    if not tr.IsPlaying then
                        tr:Play(0.05, 1, animSpeed)
                    else
                        tr:AdjustSpeed(animSpeed)
                    end
                    lastPlayingTrack = tr
                end)
            end
        end
    end

    -- Deep Unblocked Boss Discovery (Pruned + Memoized for Zero Boss-Tab Lag)
    local function scanFastRealBossSources()
        if CollectionService then
            for _, tagName in ipairs({"BossEventBoss"}) do
                local okT, tagged = pcall(CollectionService.GetTagged, CollectionService, tagName)
                if okT and tagged then
                    for _, inst in ipairs(tagged) do
                        local m = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
                        if m and not isExcludedModel(m) then Combat.candidateBossModels[m] = true end
                    end
                end
            end
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            if ch:IsA("Model") and not isExcludedModel(ch) and isRealBossEventModel(ch) then
                Combat.candidateBossModels[ch] = true
            end
        end
        for _, dirName in ipairs({"Events", "bossMaps", "BossMaps", "BossArena", "EventArena", "Bosses", "BossEvent"}) do
            local evRoot = workspace:FindFirstChild(dirName)
            if evRoot then
                for _, ch in ipairs(evRoot:GetChildren()) do
                    if ch:IsA("Model") then
                        if not isExcludedModel(ch) and modelHasHpSignal(ch) then Combat.candidateBossModels[ch] = true end
                    end
                    for _, sub in ipairs(ch:GetChildren()) do
                        if sub:IsA("Model") and not isExcludedModel(sub) and modelHasHpSignal(sub) then
                            Combat.candidateBossModels[sub] = true
                        end
                    end
                end
            end
        end
    end

    function Combat.refreshTargets(rootPos, force)
        local now = M.clock()
        local hasLockedBoss = (Config.AutoKillBoss and BossEngine.currentBossModel ~= nil and BossEngine.currentBossModel.Parent ~= nil)
        local scanMinInt = hasLockedBoss and 3.5 or (Config.AutoKillBoss and 1.2 or (Config.AutoPunch and 1.8 or 3.0))
        if not force and (now - Combat.lastTargetScan < scanMinInt) then return end
        Combat.lastTargetScan = now

        if not hasLockedBoss then
            scanFastRealBossSources()
        end

        local deepInt = Config.AutoKillBoss and (hasLockedBoss and 22.0 or ((#Combat.bossTargets == 0) and 4.0 or 12.0)) or (Config.AutoPunch and 10.0 or 14.0)
        local needDeep = force or (now - Combat.lastDeepScan >= deepInt)
        local skipRocks = (Config.AutoKillBoss == true)
        local skipBossWalk = (not Config.AutoKillBoss and Config.AutoPunch and not force)
        local newRocks = (needDeep and not skipRocks) and {} or Combat.rockTargets

        if needDeep then
            Combat.lastDeepScan = now

            if not skipBossWalk then
                for _, guiRoot in ipairs({workspace, Player:FindFirstChildOfClass("PlayerGui")}) do
                    if guiRoot then
                        for _, bb in ipairs(guiRoot:GetChildren()) do
                            if bb:IsA("BillboardGui") and bb.Adornee and bb.Adornee.Parent then
                                local hostModel = bb.Adornee:IsA("Model") and bb.Adornee or bb.Adornee:FindFirstAncestorOfClass("Model")
                                if hostModel and not isExcludedModel(hostModel) then
                                    Combat.adorneeGuiByModel[hostModel] = bb
                                    Combat.candidateBossModels[hostModel] = true
                                end
                            end
                        end
                    end
                end

                if CollectionService then
                    for _, tName in ipairs(BOSS_CS_TAGS) do
                        local okT, tagged = pcall(CollectionService.GetTagged, CollectionService, tName)
                        if okT and tagged then
                            for _, inst in ipairs(tagged) do Combat.registerCandidateModel(inst) end
                        end
                    end
                end
            end

            local function walkWorkspace(container, depth, inBossZone)
                local maxD = inBossZone and 6 or 3
                if depth > maxD then return end
                for _, child in ipairs(container:GetChildren()) do
                    if child ~= Player.Character and not child:IsA("Terrain") and not child:IsA("Camera") then
                        local cl = child.Name:lower()
                        local childInZone = inBossZone or cl == "events" or cl:find("arena", 1, true) or hasKw(cl, BOSS_FOLDER_KW)
                        if not childInZone and EXACT_SKIP_MODELS[cl] then
                            if cl == "rocks" or cl == "machinesfolder" or cl == "machines" then
                                if not skipRocks then
                                    for _, obj in ipairs(child:GetChildren()) do
                                        if obj:IsA("Model") and hasKw(obj.Name:lower(), ROCK_KW) then
                                            local tp = obj:FindFirstChildWhichIsA("BasePart")
                                            if tp then newRocks[#newRocks + 1] = {part = tp, dist = (tp.Position - rootPos).Magnitude} end
                                        elseif obj:IsA("BasePart") and obj:FindFirstChildOfClass("TouchTransmitter") then
                                            newRocks[#newRocks + 1] = {part = obj, dist = (obj.Position - rootPos).Magnitude}
                                        end
                                    end
                                end
                            end
                        elseif child:IsA("Model") then
                            if isPetModel(child) or Players:GetPlayerFromCharacter(child) then
                                -- never target pets or player avatars
                            else
                                if not skipBossWalk and not isExcludedModel(child) and modelHasHpSignal(child) then
                                    Combat.candidateBossModels[child] = true
                                elseif not skipRocks and (hasPatternKw(cl, SCENERY_ONLY_SKIP_KW) or (cl:find("rock", 1, true) and not cl:find("boss", 1, true) and not cl:find("golem", 1, true))) then
                                    if hasKw(cl, ROCK_KW) and not cl:find("gym", 1, true) and not cl:find("arena", 1, true) then
                                        local tp = child:FindFirstChildWhichIsA("BasePart")
                                        if tp then newRocks[#newRocks + 1] = {part = tp, dist = (tp.Position - rootPos).Magnitude} end
                                    end
                                end
                                if not skipBossWalk and not child:FindFirstChildOfClass("Humanoid") and not hasKw(cl, PURE_SKIP_FOLDERS) and not (not childInZone and hasPatternKw(cl, STRICT_PROP_SKIP_KW)) then
                                    walkWorkspace(child, depth + 1, childInZone)
                                end
                            end
                        elseif child:IsA("Folder") or child:IsA("Configuration") then
                            if cl == "rocks" or cl == "machinesfolder" or cl:find("machine") then
                                if not skipRocks then
                                    for _, obj in ipairs(child:GetChildren()) do
                                        if obj:IsA("Model") and hasKw(obj.Name:lower(), ROCK_KW) then
                                            local tp = obj:FindFirstChildWhichIsA("BasePart")
                                            if tp then newRocks[#newRocks + 1] = {part = tp, dist = (tp.Position - rootPos).Magnitude} end
                                        elseif obj:IsA("BasePart") and obj:FindFirstChildOfClass("TouchTransmitter") then
                                            newRocks[#newRocks + 1] = {part = obj, dist = (obj.Position - rootPos).Magnitude}
                                        end
                                    end
                                end
                            elseif not skipBossWalk and not hasKw(cl, PURE_SKIP_FOLDERS) then
                                walkWorkspace(child, depth + 1, childInZone)
                            end
                        elseif not skipRocks and depth == 1 and child:IsA("BasePart") and child:FindFirstChildOfClass("TouchTransmitter") and hasKw(cl, ROCK_KW) then
                            newRocks[#newRocks + 1] = {part = child, dist = (child.Position - rootPos).Magnitude}
                        end
                    end
                end
            end
            walkWorkspace(workspace, 1, false)
        elseif not skipRocks then
            for _, r in ipairs(newRocks) do
                if r.part and r.part.Parent then r.dist = (r.part.Position - rootPos).Magnitude else r.dist = 9e9 end
            end
        end

        local players = {}
        if not skipRocks then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= Player and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Torso") or plr.Character:FindFirstChild("UpperTorso")
                    local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                    if hrp and hum and hum.Health > 0 then
                        local dist = (hrp.Position - rootPos).Magnitude
                        if dist <= 45 then players[#players + 1] = {part = hrp, hum = hum, dist = dist} end
                    end
                end
            end
        end

        local rawBosses = {}
        for model in pairs(Combat.candidateBossModels) do
            if not (model and model.Parent) or isExcludedModel(model) then
                Combat.candidateBossModels[model] = nil
                cachedBossHpRef[model] = nil
            else
                pcall(function()
                    local hrp, head, bodyStats = resolveBossParts(model)
                    if hrp and bodyStats.valid then
                        local isTagged = hasBossEventTag(model)
                        local hasDirectHb = (model:FindFirstChild("BossDamageHitbox", true) ~= nil)
                        local hasVisBody = (bodyStats.realVisCount or 0) >= 2
                        -- Skip completely invisible ghost/proxy models unless they have an active BossEvent tag + hitbox
                        if hasVisBody or (isTagged and hasDirectHb) then
                            local hum, hp, maxHp, hpPending = readBossHealth(model, bodyStats)
                            if maxHp > 0 and hp > 0 then
                                local tag, hasFractionBar, tierWord, inBossCont = buildBossSearchTag(model, hum)
                                if isConfirmedBossModel(model, hum, maxHp, hrp, tag, hasFractionBar, inBossCont, bodyStats) then
                                    local dist = (hrp.Position - rootPos).Magnitude
                                    local priScore = (isTagged and 1000 or 0)
                                        + (hasDirectHb and 400 or 0)
                                        + (hasVisBody and 200 or 0)
                                        + (M.min(bodyStats.realVisCount or 0, 20) * 5)
                                        + ((bodyStats.height >= 6) and 80 or 0)
                                        + ((not hpPending) and 120 or 0)
                                        + (inBossCont and 60 or 0)
                                    rawBosses[#rawBosses + 1] = {
                                        model = model, name = model.Name, searchTag = tag,
                                        tierWord = tierWord, hpPending = hpPending, bodyStats = bodyStats,
                                        isTagged = isTagged, hasDirectHb = hasDirectHb, priScore = priScore,
                                        hasDamageHitbox = hasDirectHb or isRealBossEventModel(model),
                                        head = head or hrp, part = hrp, hitParts = getBossHitParts(model, head or hrp, hrp, bodyStats),
                                        hum = hum, hp = hp, maxHp = maxHp, dist = dist,
                                    }
                                end
                            end
                        end
                    end
                end)
            end
        end

        -- Deduplicate nested parent/child boss models AND duplicate same-position/same-name proxies!
        local bosses = {}
        table.sort(rawBosses, function(a, b)
            if a.priScore ~= b.priScore then return a.priScore > b.priScore end
            return a.dist < b.dist
        end)
        for _, cand in ipairs(rawBosses) do
            local isDup = false
            for _, kept in ipairs(bosses) do
                if cand.model:IsDescendantOf(kept.model) or kept.model:IsDescendantOf(cand.model) then
                    isDup = true; break
                end
                if (cand.part.Position - kept.part.Position).Magnitude <= 14 and cand.name == kept.name then
                    isDup = true; break
                end
                -- If a tagged+hitbox boss of the same name already exists, drop untagged proxy clones of the same name!
                if cand.name == kept.name and kept.isTagged and not cand.isTagged and not cand.hasDirectHb then
                    isDup = true; break
                end
            end
            if not isDup then
                bosses[#bosses + 1] = cand
            end
        end

        if not skipRocks then
            table.sort(newRocks, function(a, b) return a.dist < b.dist end)
            table.sort(players, function(a, b) return a.dist < b.dist end)
        end
        table.sort(bosses, function(a, b)
            if a.priScore ~= b.priScore then return a.priScore > b.priScore end
            if (a.hpPending == true) ~= (b.hpPending == true) then
                return not a.hpPending
            end
            return a.dist < b.dist
        end)
        Combat.rockTargets = newRocks; Combat.bossTargets = bosses; Combat.playerTargets = players
    end

    local lastActivate = 0
    function Combat.executeStrike(isRightHand, touchCount, skipAnim, focusBoss)
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not (hum and hum.Health > 0 and root) then return false end

        local handArg = isRightHand and "rightHand" or "leftHand"
        if Remotes.lastScan < 0 then Remotes.refresh(false) end
        local m = Remotes.getPrimaryMuscle()

        local tool = getCachedPunchTool()
        if tool then
            if tool.Parent ~= char then
                pcall(function() hum:EquipTool(tool) end)
                if tool.Parent ~= char then pcall(function() tool.Parent = char end) end
            end
            local now = M.clock()
            local actCd = focusBoss and 0.08 or 0.10
            if now - lastActivate >= actCd then
                lastActivate = now
                pcall(tool.Activate, tool)
                if not focusBoss and not m then
                    for _, rem in ipairs(Remotes.toolRemotes) do
                        if rem and rem.Parent and (rem == tool or rem:IsDescendantOf(tool)) then
                            if rem:IsA("RemoteFunction") then task.spawn(pcall, rem.InvokeServer, rem)
                            else pcall(rem.FireServer, rem) end
                        end
                    end
                end
            end
        end
        if not skipAnim then
            triggerVisualSwing(char, hum, tool, focusBoss and 220 or 160)
        end

        local dualRealBoss = focusBoss and focusBoss.hasDamageHitbox == true
        if m then
            if m:IsA("RemoteFunction") then
                if Combat.rfInFlight[m] == nil then
                    Combat.rfInFlight[m] = true
                    task.spawn(function()
                        pcall(m.InvokeServer, m, "punch", handArg)
                        if dualRealBoss then
                            pcall(m.InvokeServer, m, "punch", isRightHand and "leftHand" or "rightHand")
                        end
                        Combat.rfInFlight[m] = nil
                    end)
                end
            else
                pcall(m.FireServer, m, "punch", handArg)
                if dualRealBoss and not skipAnim then
                    pcall(m.FireServer, m, "punch", isRightHand and "leftHand" or "rightHand")
                end
            end
        end
        if #Remotes.punchRemotes > 0 then
            for i = 1, M.min(#Remotes.punchRemotes, 2) do
                local prem = Remotes.punchRemotes[i]
                if prem and prem.Parent and prem ~= m then
                    if prem:IsA("RemoteFunction") then
                        if Combat.rfInFlight[prem] == nil then
                            Combat.rfInFlight[prem] = true
                            task.spawn(function()
                                pcall(prem.InvokeServer, prem, handArg)
                                Combat.rfInFlight[prem] = nil
                            end)
                        end
                    else
                        pcall(prem.FireServer, prem, handArg)
                    end
                end
            end
        end
        if focusBoss and #Remotes.combatRemotes > 0 then
            for _, crem in ipairs(Remotes.combatRemotes) do
                if crem and crem.Parent then
                    if crem:IsA("RemoteFunction") then
                        if Combat.rfInFlight[crem] == nil then
                            Combat.rfInFlight[crem] = true
                            task.spawn(function()
                                pcall(crem.InvokeServer, crem, focusBoss.model)
                                Combat.rfInFlight[crem] = nil
                            end)
                        end
                    else pcall(crem.FireServer, crem, focusBoss.model) end
                end
            end
        end

        if firetouchinterest and touchCount > 0 then
            local rightLimb = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm")
            local leftLimb = char:FindFirstChild("LeftHand") or char:FindFirstChild("Left Arm")
            local limb = isRightHand and rightLimb or leftLimb
            local otherLimb = isRightHand and leftLimb or rightLimb
            local handle = tool and tool.Parent == char and tool:FindFirstChild("Handle")
            local hitter = limb or handle or root
            if hitter and hitter:IsA("BasePart") then
                local bObj = focusBoss or Combat.bossTargets[1]
                local bInReach = false
                if bObj and bObj.model and bObj.model.Parent then
                    local reachLim = focusBoss and M.max(110, (bObj.bodyStats and bObj.bodyStats.maxSpan or 30) + 70) or 35
                    local dmgHb = bObj.hitParts and bObj.hitParts[1]
                    if dmgHb and dmgHb.Parent and (dmgHb.Position - root.Position).Magnitude <= reachLim then
                        bInReach = true
                    elseif bObj.head and bObj.head.Parent and (bObj.head.Position - root.Position).Magnitude <= reachLim then
                        bInReach = true
                    elseif bObj.part and bObj.part.Parent and (bObj.part.Position - root.Position).Magnitude <= reachLim then
                        bInReach = true
                    end
                end
                if bInReach and bObj and bObj.model and bObj.model.Parent then
                    local _, curHP = readBossHealth(bObj.model, bObj.bodyStats)
                    if curHP > 0 then
                        local hitParts = bObj.hitParts
                        local pCount = #hitParts
                        if pCount > 0 then
                            local maxHits = focusBoss and M.min(pCount, 6) or 1
                            for b = 1, maxHits do
                                local tgt = hitParts[((b - 1) % pCount) + 1]
                                if tgt and tgt.Parent then
                                    local isRealHb = (tgt.Name == "BossDamageHitbox") or (tgt:FindFirstChildOfClass("TouchTransmitter") ~= nil)
                                    if isRealHb then
                                        pcall(firetouchinterest, tgt, hitter, 0)
                                        pcall(firetouchinterest, tgt, hitter, 1)
                                        pcall(firetouchinterest, hitter, tgt, 0)
                                        pcall(firetouchinterest, hitter, tgt, 1)
                                        if focusBoss and otherLimb and otherLimb:IsA("BasePart") then
                                            pcall(firetouchinterest, tgt, otherLimb, 0)
                                            pcall(firetouchinterest, tgt, otherLimb, 1)
                                        end
                                        if focusBoss and root ~= hitter then
                                            pcall(firetouchinterest, tgt, root, 0)
                                            pcall(firetouchinterest, tgt, root, 1)
                                        end
                                    else
                                        pcall(firetouchinterest, hitter, tgt, 0)
                                        pcall(firetouchinterest, hitter, tgt, 1)
                                        if focusBoss then
                                            pcall(firetouchinterest, tgt, hitter, 0)
                                            pcall(firetouchinterest, tgt, hitter, 1)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if not focusBoss then
                    local rock = Combat.rockTargets[1]
                    if rock and rock.part and rock.part.Parent and (rock.part.Position - root.Position).Magnitude <= 22 then
                        pcall(firetouchinterest, hitter, rock.part, 0)
                        pcall(firetouchinterest, hitter, rock.part, 1)
                    end
                    local plrTgt = Combat.playerTargets[1]
                    if plrTgt and plrTgt.dist <= 22 and plrTgt.hum and plrTgt.hum.Health > 0 and plrTgt.part and plrTgt.part.Parent then
                        pcall(firetouchinterest, hitter, plrTgt.part, 0)
                        pcall(firetouchinterest, hitter, plrTgt.part, 1)
                    end
                end
            end
        end
        return m ~= nil or tool ~= nil
    end

    local BEACH_HOP_FILE = "yui_free_beach_boss_hop.json"
    local BEACH_HOP_COOLDOWN = 720

    local function loadBeachHopState()
        pcall(function()
            if type(isfile) == "function" and type(readfile) == "function" and isfile(BEACH_HOP_FILE) then
                local raw = readfile(BEACH_HOP_FILE)
                if type(raw) == "string" and raw ~= "" then
                    local okD, rec = pcall(HttpService.JSONDecode, HttpService, raw)
                    if okD and type(rec) == "table" and tonumber(rec.killedAt) then
                        local age = os.time() - tonumber(rec.killedAt)
                        local curJob = tostring(game.JobId or "")
                        local prevJob = tostring(rec.jobId or "")
                        -- Only skip Beach Boss if the player server-hopped to a DIFFERENT server within the same boss cycle
                        if age >= 0 and age < BEACH_HOP_COOLDOWN and prevJob ~= "" and curJob ~= "" and prevJob ~= curJob then
                            BossEngine.skipBeachAfterHop = true
                            BossEngine.skipBeachUntil = tonumber(rec.killedAt) + BEACH_HOP_COOLDOWN
                        end
                    end
                end
            end
        end)
    end

    local function recordBeachBossKilledInServer()
        pcall(function()
            if type(writefile) == "function" then
                local payload = HttpService:JSONEncode({
                    jobId = tostring(game.JobId or ""),
                    placeId = tonumber(game.PlaceId) or 0,
                    killedAt = os.time(),
                })
                writefile(BEACH_HOP_FILE, payload)
            end
        end)
    end

    loadBeachHopState()

    local function shouldSkipBeachOnHop()
        if not BossEngine.skipBeachAfterHop then return false end
        if os.time() >= (BossEngine.skipBeachUntil or 0) then
            BossEngine.skipBeachAfterHop = false
            return false
        end
        return true
    end

    local function getSelectedBossObj()
        local sel = Config.SelectedBoss or "Common Boss"
        local selOpt = nil
        for _, opt in ipairs(BossEngine.OPTIONS) do
            if opt.label == sel then selOpt = opt; break end
        end
        local keys = selOpt and selOpt.keys or {"common"}
        local wantTier = selOpt and selOpt.tier

        if keys[1] == "*" then
            -- All Bosses (Auto): skipped if Beach Boss was already killed in another server before hopping
            if shouldSkipBeachOnHop() then return nil end
            for _, b in ipairs(Combat.bossTargets) do
                if b and b.model and b.model.Parent and b.part and b.part.Parent and (tonumber(b.hp) or 0) > 0 then
                    return b
                end
            end
            return nil
        end

        -- Pass 1: Exact tierWord match
        for _, b in ipairs(Combat.bossTargets) do
            if b and b.model and b.model.Parent and b.part and b.part.Parent and (tonumber(b.hp) or 0) > 0 then
                if wantTier and b.tierWord and b.tierWord:lower() == wantTier then
                    return b
                end
            end
        end

        -- Pass 2: Keyword searchTag match
        for _, b in ipairs(Combat.bossTargets) do
            if b and b.model and b.model.Parent and b.part and b.part.Parent and (tonumber(b.hp) or 0) > 0 then
                for _, kw in ipairs(keys) do
                    if kw:sub(1, 1) == "%" then
                        if b.searchTag:find(kw) then return b end
                    elseif b.searchTag:find(kw, 1, true) then
                        return b
                    end
                end
            end
        end
        return nil
    end

    function BossEngine.resetStats()
        BossEngine.kills = 0
        BossEngine.normalKills = 0
        BossEngine.damageDealt = 0
        BossEngine.liveDps = 0
        BossEngine.skillChargeCount = 0
        BossEngine.ultChargeCount = 0
        BossEngine.lastSkillStartT = 0
        BossEngine.lastUltStartT = 0
        BossEngine.avgSkillInterval = 0
        BossEngine.avgUltInterval = 0
        BossEngine.isCharging = false
        BossEngine.chargeKind = nil
        BossEngine.chargePct = 0
        BossEngine.chargeRemSec = 0
        BossEngine.chargeSigKey = nil
        BossEngine.prevEngagedModel = nil
        BossEngine.prevEngagedHP = nil
    end

    local DANGER_ATTR_EXACT = {
        charging = true, casting = true,
        telegraph = true, aoe = true, ultimate = true, ult = true, meteor = true,
        slam = true, shockwave = true, laser = true, nova = true,
    }
    local DANGER_ATTR_KW = {"charging", "casting", "telegraph", "aoe", "ultimate", "meteor"}
    local CHARGE_NUM_KW = {"charge", "chargeprogress", "skillcharge", "ultcharge", "castprogress", "windup"}
    local IDLE_ATTR_STR = {none = true, idle = true, ready = true, ["false"] = true, ["0"] = true, normal = true, walk = true, chase = true}
    local DANGER_ANIM_KW = {"aoe", "ult", "ultimate", "slam", "smash", "stomp", "charge", "windup", "meteor", "shockwave", "nova", "super", "skill"}
    local DANGER_GUI_KW  = {"warning", "ultimate", "charging", "casting", "slam", "meteor", "laser", "shockwave", "aoe"}
    local dangerAnimSeen = setmetatable({}, {__mode = "k"})

    local function isActiveDangerAttr(ak, av)
        if av == false or av == nil or av == 0 then return false end
        local al = tostring(ak):lower()
        if al:sub(1, 10) == "bossattack" then return false end
        -- Cooldowns count down between attacks; they do not mean an attack is active.
        if al:find("cooldown", 1, true) then return false end
        local keyMatch = DANGER_ATTR_EXACT[al] or hasKw(al, DANGER_ATTR_KW)
        if av == true then return keyMatch end
        if type(av) == "string" then
            local vl = av:lower():gsub("^%s+", ""):gsub("%s+$", "")
            if vl == "" or IDLE_ATTR_STR[vl] then return false end
            if keyMatch then return true end
            if (al == "state" or al == "currentskill" or al == "action") and (DANGER_ATTR_EXACT[vl] or hasKw(vl, DANGER_ATTR_KW)) then
                return true
            end
        end
        return false
    end

    local function readChargeAttrRatio(host)
        if not host then return nil end
        for ak, av in pairs(host:GetAttributes()) do
            if type(av) == "number" and av > 0 then
                local al = tostring(ak):lower()
                if hasKw(al, CHARGE_NUM_KW) and not al:find("max", 1, true) then
                    local ratio = (av <= 1.05) and av or (av / 100)
                    if ratio >= 0 and ratio <= 1.5 then return ratio end
                end
            end
        end
        return nil
    end

    function BossEngine.notifyWatchDescendant(d)
        if not d then return end
        local curBoss = BossEngine.currentBossModel
        if curBoss and d:IsDescendantOf(curBoss) then
            if BossEngine.watchCache[curBoss] then
                BossEngine.watchCache[curBoss].t = -100
            end
        end
    end

    local function getBossWatchEntry(bossModel, now)
        local entry = BossEngine.watchCache[bossModel]
        if entry and (now - entry.t < 2.5) then return entry end
        local bools, nums, labels, highlights = {}, {}, {}, {}
        local function collectFrom(root)
            if not root then return end
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("BoolValue") then
                    local dl = d.Name:lower()
                    if DANGER_ATTR_EXACT[dl] or hasKw(dl, DANGER_ATTR_KW) then bools[#bools + 1] = d end
                elseif d:IsA("NumberValue") or d:IsA("IntValue") then
                    local dl = d.Name:lower()
                    if hasKw(dl, CHARGE_NUM_KW) and not dl:find("max", 1, true) then nums[#nums + 1] = d end
                elseif d:IsA("TextLabel") and d:FindFirstAncestorOfClass("BillboardGui") then
                    labels[#labels + 1] = d
                elseif d:IsA("Highlight") then
                    highlights[#highlights + 1] = d
                end
            end
        end
        collectFrom(bossModel)
        if Combat.adorneeGuiByModel[bossModel] then
            collectFrom(Combat.adorneeGuiByModel[bossModel])
        end
        entry = {bools = bools, nums = nums, labels = labels, highlights = highlights, t = now}
        BossEngine.watchCache[bossModel] = entry
        return entry
    end

    local BASIC_ATK_KIND = {
        [""] = true, none = true, idle = true, walk = true, run = true,
        basic = true, melee = true, normal = true, punch = true, jab = true, hit = true, swing = true,
    }
    local SKILL_ATK_KW = {
        "stomp", "slam", "shock", "wave", "aoe", "ult", "ultimate", "jump", "leap",
        "meteor", "laser", "beam", "blast", "skill", "nova", "pulse", "smash",
        "charge", "barrage", "special", "quake", "ground", "cone", "line", "ring",
        "explosion", "bomb", "eruption", "spin", "whirlwind", "tornado", "super",
        "plasma", "energy", "pound", "sweep", "burst", "void", "cosmic", "gravity",
        "vortex", "rain", "crush", "roar", "fury", "rage",
    }
    local ULT_ATK_KW = {"ult", "ultimate", "nova", "meteor", "eruption", "quake", "super", "arena", "cosmic", "void", "cataclysm"}

    local function getPartScaledSize(p)
        local sx, sy, sz = p.Size.X, p.Size.Y, p.Size.Z
        local mesh = p:FindFirstChildWhichIsA("DataModelMesh")
        if mesh and mesh.Scale then
            local sc = mesh.Scale
            -- SpecialMesh / CylinderMesh / BlockMesh can inflate visual telegraph radius far beyond BasePart.Size!
            if not (mesh:IsA("SpecialMesh") and mesh.MeshType == Enum.MeshType.FileMesh) then
                sx = M.max(sx, sx * M.abs(sc.X))
                sy = M.max(sy, sy * M.abs(sc.Y))
                sz = M.max(sz, sz * M.abs(sc.Z))
            else
                sx = M.max(sx, M.abs(sc.X))
                sy = M.max(sy, M.abs(sc.Y))
                sz = M.max(sz, M.abs(sc.Z))
            end
        end
        return sx, sy, sz
    end

    local function getPartWorldBox(p)
        local cf = p.CFrame
        local sx, sy, sz = getPartScaledSize(p)
        local rx, ry, rz = cf.RightVector, cf.UpVector, cf.LookVector
        local wx = M.abs(rx.X) * sx + M.abs(ry.X) * sy + M.abs(rz.X) * sz
        local wy = M.abs(rx.Y) * sx + M.abs(ry.Y) * sy + M.abs(rz.Y) * sz
        local wz = M.abs(rx.Z) * sx + M.abs(ry.Z) * sy + M.abs(rz.Z) * sz
        return wx, wy, wz
    end

    local function getCharHipOffset(hum, root)
        local hip = (hum and hum.HipHeight and hum.HipHeight > 0) and hum.HipHeight or 2.0
        local halfH = (root and root.Size and root.Size.Y or 2.0) * 0.5
        return hip + halfH
    end

    local sharedFloorRayParams = RaycastParams.new()
    sharedFloorRayParams.FilterType = Enum.RaycastFilterType.Exclude
    sharedFloorRayParams.IgnoreWater = false

    local function raycastSolidGroundY(x, z, startY, bossModel)
        local ignoreList = {}
        if Player.Character then ignoreList[1] = Player.Character end
        if bossModel then ignoreList[#ignoreList + 1] = bossModel end
        local origin = Vector3.new(x, startY, z)
        local dir = Vector3.new(0, -240, 0)
        for _ = 1, 4 do
            sharedFloorRayParams.FilterDescendantsInstances = ignoreList
            local hit = workspace:Raycast(origin, dir, sharedFloorRayParams)
            if not hit or not hit.Instance then return nil end
            local inst = hit.Instance
            local isDanger = BossEngine.trackedDangerInsts[inst] ~= nil
            local ancM = inst:FindFirstAncestorOfClass("Model")
            local isPlrPart = (ancM ~= nil and Players:GetPlayerFromCharacter(ancM) ~= nil)
            if inst:IsA("Terrain") or (inst:IsA("BasePart") and inst.CanCollide and inst.Transparency < 0.92 and not isDanger and not isPlrPart) then
                return hit.Position.Y
            end
            ignoreList[#ignoreList + 1] = inst
            origin = Vector3.new(x, hit.Position.Y - 0.2, z)
        end
        return nil
    end

    local function detectArenaRadiusAt(x, z, startY, bossModel)
        local ignoreList = {}
        if Player.Character then ignoreList[1] = Player.Character end
        if bossModel then ignoreList[#ignoreList + 1] = bossModel end
        local origin = Vector3.new(x, startY, z)
        local dir = Vector3.new(0, -240, 0)
        for _ = 1, 4 do
            sharedFloorRayParams.FilterDescendantsInstances = ignoreList
            local hit = workspace:Raycast(origin, dir, sharedFloorRayParams)
            if not hit or not hit.Instance then break end
            local inst = hit.Instance
            if inst:IsA("BasePart") and inst.CanCollide and inst.Transparency < 0.92 then
                local wx, _, wz = getPartWorldBox(inst)
                local maxD = M.max(wx, wz)
                if maxD >= 90 and maxD <= 340 then
                    return M.clamp(maxD * 0.5, 92, 145)
                end
                break
            end
            ignoreList[#ignoreList + 1] = inst
            origin = Vector3.new(x, hit.Position.Y - 0.2, z)
        end
        return 108
    end

    local function getSafeFloorSurfaceY(bossModel, bHead, bPart, root, hum, now)
        local hipOff = getCharHipOffset(hum, root)
        if not BossEngine.arenaFloorY or (now - BossEngine.lastFloorRayT >= 3.0) then
            BossEngine.lastFloorRayT = now
            local refTopY = M.max(bHead.Position.Y, bPart.Position.Y) + 45
            local hitY = raycastSolidGroundY(bPart.Position.X, bPart.Position.Z, refTopY, bossModel)
            if hitY then
                BossEngine.arenaFloorY = hitY
                BossEngine.arenaRadius = detectArenaRadiusAt(bPart.Position.X, bPart.Position.Z, refTopY, bossModel)
            elseif not BossEngine.arenaFloorY then
                local originFloor = BossEngine.savedOriginCF and (BossEngine.savedOriginCF.Position.Y - hipOff) or (root.Position.Y - hipOff)
                BossEngine.arenaFloorY = originFloor
            end
        end
        return BossEngine.arenaFloorY or (root.Position.Y - hipOff), hipOff
    end

    local function extractPartVisualColor(d)
        if d.Transparency < 0.96 then
            return d.Color, false
        end
        -- Handle invisible BaseParts hosting a SurfaceGui / Decal / Texture telegraph!
        for _, ch in ipairs(d:GetChildren()) do
            if (ch:IsA("Decal") or ch:IsA("Texture")) and ch.Transparency < 0.95 then
                return ch.Color3, true
            elseif ch:IsA("SurfaceGui") and ch.Enabled then
                local guiObj = ch:FindFirstChildWhichIsA("Frame", true) or ch:FindFirstChildWhichIsA("ImageLabel", true)
                if guiObj and guiObj.Visible then
                    if guiObj:IsA("ImageLabel") and guiObj.ImageTransparency < 0.95 then
                        return guiObj.ImageColor3, true
                    elseif guiObj.BackgroundTransparency < 0.95 then
                        return guiObj.BackgroundColor3, true
                    end
                end
            end
        end
        return nil, false
    end

    local STATIC_DECOR_KW = {
        "rock", "machine", "chest", "portal", "statue", "pillar", "wall", "spawn",
        "baseplate", "floor", "arena", "orb", "debris", "rubble", "bossdamagehitbox",
        "medallion", "emblem", "symbol", "tile", "marble", "railing", "fence", "stair",
        "bridge", "column", "arch", "trim", "decor", "prop", "platform", "stage", "pedestal",
        "theme", "rarity", "border", "outline", "beach", "stadium",
        "common", "rare", "epic", "legendary", "mythic", "rainbow",
    }

    local function isInsideStaticArenaScenery(d)
        local cur = d.Parent
        for _ = 1, 5 do
            if not cur or cur == workspace or cur == game then break end
            local nl = cur.Name:lower()
            if nl:find("attack", 1, true) or nl:find("telegraph", 1, true) or nl:find("warning", 1, true)
                or nl:find("vfx", 1, true) or nl:find("effect", 1, true) or nl:find("aoe", 1, true)
                or nl:find("skill", 1, true) or nl:find("hazard", 1, true) then
                return false
            end
            if nl:find("floor", 1, true) or nl:find("decor", 1, true) or nl:find("map", 1, true)
                or nl:find("building", 1, true) or nl:find("pillar", 1, true) or nl:find("lobby", 1, true)
                or nl:find("island", 1, true) or nl:find("scenery", 1, true) or nl:find("theme", 1, true)
                or nl:find("rarity", 1, true) or nl:find("border", 1, true) or nl:find("railing", 1, true)
                or nl:find("trim", 1, true) or nl:find("stage", 1, true) or nl:find("platform", 1, true)
                or nl:find("common", 1, true) or nl:find("rare", 1, true) or nl:find("epic", 1, true)
                or nl:find("legendary", 1, true) or nl:find("mythic", 1, true) or nl:find("rainbow", 1, true) then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function isExplicitTelegraphName(dLow)
        return hasKw(dLow, AOE_KW)
            or dLow:find("telegraph", 1, true) ~= nil
            or dLow:find("indicator", 1, true) ~= nil
            or dLow:find("zone", 1, true) ~= nil
            or dLow:find("warning", 1, true) ~= nil
            or dLow:find("cone", 1, true) ~= nil
            or dLow:find("wedge", 1, true) ~= nil
    end

    -- Beach Arena dynamically changes theme color by boss rarity:
    -- Common=plain (low saturation), Rare=blue, Epic=purple, Legendary=gold, Mythic=red, Rainbow=cycles all hues.
    -- Any non-explicitly-named part that is plain OR ever visits cool hues (green/cyan/blue/purple) is arena theme decor!
    local function isArenaThemeColor(col)
        if not col then return false end
        local h, s, v = col:ToHSV()
        if s < 0.24 then return true end
        if h > 0.21 and h < 0.79 and s >= 0.20 and v >= 0.12 then return true end
        return false
    end

    function BossEngine.isDangerPart(d, bossModel, bPos, bossFloorY)
        if not (d and d.Parent) then return false, 0, false, nil end
        local dLow = d.Name:lower()
        local explicitName = isExplicitTelegraphName(dLow)
        if not explicitName and BossEngine.staticArenaParts[d] then return false, 0, false, nil end
        local floorY = bossFloorY or (bPos.Y - 6)

        -- ALL Beach bosses: ignore the first 2 red frontal skills (player is safely behind boss head);
        -- ONLY detect and dodge the yellow circular ultimate AOE!
        if not d:IsA("BasePart") then
            if d:IsA("Explosion") and (d.Position - bPos).Magnitude <= 190 then
                local rawR = tonumber(d.BlastRadius) or 34
                if rawR < 45 then return false, 0, false, nil end
                local r = M.clamp(rawR + 22, 52, 124)
                return true, r, true, {center = d.Position, isUltimate = true, isBeam = false, explicitName = true}
            end
            return false, 0, false, nil
        end

        if d.CanCollide then return false, 0, false, nil end
        local dPos = d.Position
        local dxB, dzB = dPos.X - bPos.X, dPos.Z - bPos.Z
        if (dxB * dxB + dzB * dzB) > (210 * 210) then return false, 0, false, nil end
        if M.abs(dPos.Y - floorY) > 24.0 then return false, 0, false, nil end

        local wx, wy, wz = getPartWorldBox(d)
        local maxHoriz = M.max(wx, wz)
        if maxHoriz < 4.0 or wy > 16.0 then return false, 0, false, nil end
        local sz = maxHoriz * 0.5

        if not explicitName then
            for _, skw in ipairs(STATIC_DECOR_KW) do
                if dLow:find(skw, 1, true) then
                    BossEngine.staticArenaParts[d] = true
                    return false, 0, false, nil
                end
            end
        end

        local col, hasSurfaceVis = extractPartVisualColor(d)
        if not col then
            BossEngine.seenHiddenParts[d] = true
            return false, 0, false, nil
        end

        if not explicitName and isArenaThemeColor(col) then
            BossEngine.staticArenaParts[d] = true
            return false, 0, false, nil
        end

        local h, s, v = col:ToHSV()
        local isRedOrPink = (h <= 0.075 or h >= 0.82) and s >= 0.34 and v >= 0.38
        local isBrightYellowOrange = (h > 0.075 and h <= 0.21) and s >= 0.34 and v >= 0.42
        -- Strictly ignore red/pink frontal skill telegraphs on EVERY boss!
        if isRedOrPink and not isBrightYellowOrange then
            return false, 0, false, nil
        end

        local isFlatGround = (wy <= 14.0) and ((maxHoriz / M.max(wy, 0.08)) >= 1.5)
        local isCircleLike = (d:IsA("Part") and (d.Shape == Enum.PartType.Cylinder or d.Shape == Enum.PartType.Ball))
            or (M.abs(wx - wz) <= maxHoriz * 0.24 and maxHoriz >= 6.0)

        if not (isFlatGround and isCircleLike) then
            return false, 0, false, nil
        end

        local inBoss = (bossModel ~= nil and d:IsDescendantOf(bossModel))
        local spT = BossEngine.spawnedPartTimes[d]
        local isDynamicSpawn = (spT ~= nil) and (spT >= (BossEngine.streamSettleUntil or 0))
        local wasPooledHidden = (BossEngine.seenHiddenParts[d] == true)

        if inBoss and not isDynamicSpawn and not wasPooledHidden and not explicitName then
            return false, 0, false, nil
        end

        -- Explicit Ultimate AOE names (must be yellow or explicitly named ultimate)
        if explicitName then
            local isUlt = (hasKw(dLow, ULT_ATK_KW) or isBrightYellowOrange)
            if not isUlt then
                return false, 0, false, nil
            end
            return true, M.clamp(sz + 24, 52, 134), false, {
                center = dPos, isUltimate = true, isBeam = false, part = d,
                isCircle = true, isRedRect = false, isYellowCircle = true, explicitName = true,
            }
        end

        -- Color-based detection: ONLY yellow circular ultimate AOE outside static arena scenery
        local isTranslucent = (d.Transparency >= 0.12 and d.Transparency < 0.96) or hasSurfaceVis
        local inStaticScenery = isInsideStaticArenaScenery(d)
        local allowYellowUlt = isBrightYellowOrange and not inStaticScenery
            and (isDynamicSpawn or wasPooledHidden or ((isTranslucent or d.Material == Enum.Material.Neon) and maxHoriz >= 14.0))

        if not allowYellowUlt then
            return false, 0, false, nil
        end

        -- NEVER mark immediate=true for yellow ultimate: wait until really close to hit (<1s / >=72% charge)!
        return true, M.clamp(sz + 24, 52, 134), false, {
            center = dPos, isUltimate = true, isBeam = false, part = d,
            isCircle = true, isRedRect = false, isYellowCircle = true,
            explicitName = false,
        }
    end

    local RARITY_RANGE_MULT = {
        common = 1.00,
        rare = 1.16,
        epic = 1.32,
        legendary = 1.48,
        mythic = 1.64,
        rainbow = 1.80,
        admin = 1.80,
    }

    local function getBossScaleProfile(targetObj)
        local tKey = (targetObj and targetObj.tierWord) and targetObj.tierWord:lower() or "common"
        local mult = RARITY_RANGE_MULT[tKey] or 1.00
        local maxSpan = (targetObj and targetObj.bodyStats and targetObj.bodyStats.maxSpan) or 18
        local sizeBonus = M.clamp((maxSpan - 18) * 1.45, 0, 60)
        return mult, sizeBonus, tKey
    end

    -- Exact 2D signed distance from a point (px, pz) to the OUTSIDE edge of a danger BasePart!
    -- Scales dynamically with boss rarity (Common -> Rare -> Epic -> Legendary -> Mythic -> Rainbow) & boss size!
    local function signedDistOutsideDangerPart(px, pz, part, rangeMult, sizeBonus)
        if not (part and part.Parent and part:IsA("BasePart")) then return 999 end
        local rMult = rangeMult or 1.0
        local sBonus = sizeBonus or 0
        local pPos = part.Position
        local wx, _, wz = getPartWorldBox(part)
        local maxH = M.max(wx, wz)
        local pad = M.floor(20 * rMult) + M.floor(sBonus * 0.35)
        local isCylOrCircle = (part:IsA("Part") and (part.Shape == Enum.PartType.Cylinder or part.Shape == Enum.PartType.Ball))
            or (M.abs(wx - wz) <= maxH * 0.18 and maxH >= 18.0)
        if isCylOrCircle then
            local rad = maxH * 0.5
            local col = extractPartVisualColor(part)
            if col then
                local h, s = col:ToHSV()
                if h > 0.08 and h <= 0.19 and s >= 0.40 then
                    -- Yellow ultimate shockwave expands dynamically; larger/rarer bosses have wider blast radii!
                    local minYellowRad = 68 * rMult + sBonus * 0.55
                    rad = M.max(rad, minYellowRad)
                end
            end
            local d = M.sqrt((px - pPos.X) ^ 2 + (pz - pPos.Z) ^ 2)
            return d - (rad + pad)
        end
        -- Exact oriented bounding box (OBB) distance in part's XZ plane using scaled extents + generous padding
        local sx, sy, sz = getPartScaledSize(part)
        local cf = part.CFrame
        local lp = cf:PointToObjectSpace(Vector3.new(px, pPos.Y, pz))
        local hx = sx * 0.5 + pad
        local hy = sy * 0.5 + pad
        local hz = sz * 0.5 + pad
        local dx = M.abs(lp.X) - hx
        local dy = M.abs(lp.Y) - hy
        local dz = M.abs(lp.Z) - hz
        local outX, outY, outZ = M.max(0, dx), M.max(0, dy), M.max(0, dz)
        if outX > 0 or outY > 0 or outZ > 0 then
            return M.sqrt(outX * outX + outY * outY + outZ * outZ)
        end
        return M.max(dx, M.max(dy, dz))
    end

    local function evaluatePointHazardClearance(px, pz, bossPos, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
        local rMult = rangeMult or 1.0
        local sBonus = sizeBonus or 0
        local minClear = 999
        for _, dp in ipairs(dangerParts) do
            if dp and dp.Parent and dp:IsA("BasePart") then
                local c = signedDistOutsideDangerPart(px, pz, dp, rMult, sBonus)
                if c < minClear then minClear = c end
            end
        end
        -- Protect against both circular AOE around atkCF AND wide frontal pink-red cones / rectangular slams!
        local refCF = (typeof(atkCF) == "CFrame") and atkCF or nil
        if refCF and (atkRad or 0) > 0 then
            local aPos = refCF.Position
            local dAtk = M.sqrt((px - aPos.X) ^ 2 + (pz - aPos.Z) ^ 2) - (atkRad + 18 * rMult + sBonus * 0.3)
            if dAtk < minClear then minClear = dAtk end
        end
        local coneOrigin = refCF and refCF.Position or bossPos
        local coneDirRaw = refCF and (refCF.LookVector * Vector3.new(1, 0, 1)) or bossFwd
        if coneOrigin and coneDirRaw and coneDirRaw.Magnitude > 0.1 then
            local fu = coneDirRaw.Unit
            local rx, rz = -fu.Z, fu.X
            local relX, relZ = px - coneOrigin.X, pz - coneOrigin.Z
            local along = relX * fu.X + relZ * fu.Z
            local side = M.abs(relX * rx + relZ * rz)
            local coneLen = M.max((atkRad or 0) + 22, (96 * rMult) + sBonus)
            -- Wide expanding frontal slam/cone scaled by boss rarity & size
            if along >= -18 and along <= coneLen then
                local tFrac = M.clamp(M.max(0, along) / coneLen, 0, 1)
                local coneHalfW = (32 + tFrac * 44) * rMult + sBonus * 0.4
                local dSide = side - coneHalfW
                local dEnd = M.max(-18 - along, along - coneLen)
                local dCone = (dSide > 0 or dEnd > 0) and M.sqrt(M.max(0, dSide) ^ 2 + M.max(0, dEnd) ^ 2) or M.max(dSide, dEnd)
                if dCone < minClear then minClear = dCone end
            end
        end
        if bossPos and (bossBodyRad or 0) > 0 then
            local dBoss = M.sqrt((px - bossPos.X) ^ 2 + (pz - bossPos.Z) ^ 2) - bossBodyRad
            if dBoss < minClear then minClear = dBoss end
        end
        return minClear
    end

    local function applyBossNoClip(char, on)
        if not char then return end
        if on then
            if BossEngine.noClipChar ~= char then
                BossEngine.noClipChar = char
                BossEngine.noClipBackup = setmetatable({}, {__mode = "k"})
                if BossEngine.noClipConn then
                    pcall(function() BossEngine.noClipConn:Disconnect() end)
                    BossEngine.noClipConn = nil
                end
                for _, p in ipairs(char:GetChildren()) do
                    if p:IsA("BasePart") then
                        BossEngine.noClipBackup[p] = p.CanCollide
                        if p.CanCollide then p.CanCollide = false end
                    end
                end
                BossEngine.noClipConn = char.ChildAdded:Connect(function(p)
                    if Config.Active and Config.AutoKillBoss and BossEngine.noClipChar == char and p:IsA("BasePart") then
                        if BossEngine.noClipBackup[p] == nil then BossEngine.noClipBackup[p] = p.CanCollide end
                        if p.CanCollide then p.CanCollide = false end
                    end
                end)
            end
        else
            if BossEngine.noClipConn then
                pcall(function() BossEngine.noClipConn:Disconnect() end)
                BossEngine.noClipConn = nil
            end
            for p, origC in pairs(BossEngine.noClipBackup) do
                pcall(function() if p and p.Parent then p.CanCollide = origC end end)
                BossEngine.noClipBackup[p] = nil
            end
            BossEngine.noClipChar = nil
        end
    end

    function BossEngine.restoreBossHitbox()
        for part, orig in pairs(BossEngine.hitboxBackup) do
            pcall(function()
                if part and part.Parent then
                    part.Size = orig.Size
                    part.CanCollide = orig.CanCollide
                    part.Massless = orig.Massless
                    part.Transparency = orig.Transparency
                    if orig.CanTouch ~= nil then part.CanTouch = orig.CanTouch end
                    if orig.CanQuery ~= nil then part.CanQuery = orig.CanQuery end
                end
            end)
            BossEngine.hitboxBackup[part] = nil
        end
        BossEngine.expandedHitboxModel = nil
    end

    local function expandBossHitboxForTarget(target)
        local model = target and target.model
        if not (model and model.Parent) then return end
        if BossEngine.expandedHitboxModel ~= model then
            BossEngine.restoreBossHitbox()
            BossEngine.expandedHitboxModel = model
        end
        local bStats = target.bodyStats
        local bodySpan = (bStats and bStats.valid and bStats.maxSpan > 0) and bStats.maxSpan or 22
        local bodyHeight = (bStats and bStats.valid and bStats.height > 0) and bStats.height or 22
        -- Large expanded hitbox enveloping the far-behind-head hover zone so every punch connects easily
        local spanXZ = M.clamp(M.max(bodySpan * 2.6, 104), 104, 170)
        local spanY  = M.clamp(M.max(bodyHeight + 56, 86), 86, 150)
        local targetSize = Vector3.new(spanXZ, spanY, spanXZ)

        local hbTargets, seenHb = {}, {}
        local function addHb(p, requireInvisible)
            if not (p and p:IsA("BasePart") and p.Parent) or seenHb[p] then return end
            local origRec = BossEngine.hitboxBackup[p]
            local effTrans = (origRec and origRec.Transparency) or p.Transparency
            if requireInvisible and effTrans < 0.85 then return end
            seenHb[p] = true
            hbTargets[#hbTargets + 1] = p
        end

        addHb(model:FindFirstChild("BossDamageHitbox", true), false)
        addHb(model:FindFirstChild("Hitbox", true), false)
        addHb(model:FindFirstChild("HumanoidRootPart", true), true)
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then
                local nl = d.Name:lower()
                if nl == "bossdamagehitbox" or nl:find("hitbox", 1, true) then
                    addHb(d, false)
                elseif d:FindFirstChildOfClass("TouchTransmitter") ~= nil then
                    addHb(d, true)
                end
            end
        end
        if #hbTargets == 0 and target.part then
            addHb(target.part, false)
        end

        for _, hb in ipairs(hbTargets) do
            if BossEngine.hitboxBackup[hb] == nil then
                BossEngine.hitboxBackup[hb] = {
                    Size = hb.Size,
                    CanCollide = hb.CanCollide,
                    Massless = hb.Massless,
                    Transparency = hb.Transparency,
                    CanTouch = hb.CanTouch,
                    CanQuery = hb.CanQuery,
                }
            end
            pcall(function()
                hb.CanCollide = false
                hb.Massless = true
                hb.CanTouch = true
                hb.CanQuery = true
                hb.Transparency = 1
                if hb.Size ~= targetSize then
                    hb.Size = targetSize
                end
            end)
        end
    end

    function BossEngine.restoreNoClip()
        BossEngine.lastHoverCF = nil
        BossEngine.tweenStartPos = nil
        BossEngine.restoreBossHitbox()
        applyBossNoClip(Player.Character, false)
    end

    local cachedAoeState, cachedAoeRad, cachedHazardMeta = false, 36, nil
    local lastRootAoeScan = -100

    local function registerBossChargeStart(kind, sigKey, now)
        local isNew = false
        if sigKey ~= nil then
            if BossEngine.chargeSigKey ~= sigKey then
                BossEngine.chargeSigKey = sigKey
                isNew = true
            end
        elseif not BossEngine.isCharging and (now - (BossEngine.chargeEndT or 0)) >= 0.55 then
            isNew = true
        end
        if isNew then
            BossEngine.chargeStartT = now
            if kind == "Ultimate" then
                if BossEngine.lastUltStartT > 0 then
                    local gap = now - BossEngine.lastUltStartT
                    if gap >= 2.0 and gap <= 120 then
                        BossEngine.avgUltInterval = (BossEngine.avgUltInterval > 0) and (BossEngine.avgUltInterval * 0.65 + gap * 0.35) or gap
                    end
                end
                BossEngine.lastUltStartT = now
                BossEngine.ultChargeCount += 1
            else
                if BossEngine.lastSkillStartT > 0 then
                    local gap = now - BossEngine.lastSkillStartT
                    if gap >= 1.2 and gap <= 90 then
                        BossEngine.avgSkillInterval = (BossEngine.avgSkillInterval > 0) and (BossEngine.avgSkillInterval * 0.65 + gap * 0.35) or gap
                    end
                end
                BossEngine.lastSkillStartT = now
                BossEngine.skillChargeCount += 1
            end
        end
    end

    local function detectBossAOEOrUlt(bossObj, now, groundFloorY)
        if not bossObj or not bossObj.part or not bossObj.part.Parent then return false, 36, nil end

        local bPos = bossObj.part.Position
        local bossFloorY = groundFloorY or BossEngine.arenaFloorY or (bPos.Y - 6)
        local dangerRadius, telegraphNow, immediateNow = 0, false, false
        local inFirstHalfCharge = false
        local chargingDetected, chargeKind, chargePct, chargeRem, chargeSig = false, "Skill", 0, 0, nil
        local bestMeta = nil

        if (now - BossEngine.lastAoeCheck) >= 0.04 then
            BossEngine.lastAoeCheck = now

            pcall(function()
                local okSrv, srvNow = pcall(function() return workspace:GetServerTimeNow() end)
                if not okSrv or type(srvNow) ~= "number" then srvNow = os.time() end
                local atkHosts = {bossObj.model}
                if bossObj.model.Parent and bossObj.model.Parent ~= workspace then
                    atkHosts[#atkHosts + 1] = bossObj.model.Parent
                end

                local atkSeq, atkKind, atkCF, atkImpact, atkAttrRad, numCharge = nil, nil, nil, nil, nil, nil
                local function pullHostAttrs(aHost)
                    if atkSeq == nil then atkSeq = aHost:GetAttribute("BossAttackSequence") end
                    if atkKind == nil then atkKind = aHost:GetAttribute("BossAttackKind") end
                    if atkCF == nil then atkCF = aHost:GetAttribute("BossAttackCFrame") end
                    if atkImpact == nil then atkImpact = tonumber(aHost:GetAttribute("BossAttackImpactTime")) end
                    if atkAttrRad == nil then
                        atkAttrRad = tonumber(aHost:GetAttribute("BossAttackRadius"))
                            or tonumber(aHost:GetAttribute("AOERadius"))
                            or tonumber(aHost:GetAttribute("SkillRadius"))
                            or tonumber(aHost:GetAttribute("AttackRadius"))
                    end
                    if numCharge == nil then numCharge = readChargeAttrRatio(aHost) end
                end
                for _, aHost in ipairs(atkHosts) do
                    pullHostAttrs(aHost)
                end
                -- Only read global workspace BossAttack attributes if they belong to THIS boss (within 190 studs!)
                if atkImpact == nil and atkSeq == nil then
                    local wsCF = workspace:GetAttribute("BossAttackCFrame")
                    local wsMatchesThisBoss = false
                    if typeof(wsCF) == "CFrame" then
                        wsMatchesThisBoss = ((wsCF.Position - bPos).Magnitude <= 190)
                    elseif #Combat.bossTargets <= 1 then
                        wsMatchesThisBoss = true
                    end
                    if wsMatchesThisBoss then
                        pullHostAttrs(workspace)
                    end
                end

                local kindLow = (type(atkKind) == "string") and atkKind:lower():gsub("^%s+", ""):gsub("%s+$", "") or ""
                local isBasicOrIdle = BASIC_ATK_KIND[kindLow] == true
                local isSkillAtk = (not isBasicOrIdle) and hasKw(kindLow, SKILL_ATK_KW)
                local isUltAtk = (not isBasicOrIdle) and hasKw(kindLow, ULT_ATK_KW)
                local hazardCenter = (typeof(atkCF) == "CFrame") and atkCF.Position or bPos
                local baseAtkRad = atkAttrRad and M.clamp(atkAttrRad + 24, 48, 110)
                    or (isUltAtk and 88 or (isSkillAtk and 62 or 48))

                if atkImpact ~= nil and atkImpact > 0 then
                    local rem = atkImpact - srvNow
                    if BossEngine.lastAtkImpact ~= atkImpact or (atkSeq ~= nil and atkSeq ~= BossEngine.lastAttackSeq) then
                        BossEngine.lastAtkImpact = atkImpact
                        BossEngine.lastAttackSeq = atkSeq
                        if rem > 0 then
                            BossEngine.seqStart = srvNow
                            BossEngine.seqTotal = M.clamp(rem, 0.25, 8.0)
                        end
                    end
                    local seqTotal = BossEngine.seqTotal or M.clamp(rem, 0.25, 8.0)
                    local isUltByDur = isUltAtk or (seqTotal >= 1.85)
                    local isTelegraphedSkill = isSkillAtk or isUltByDur or (not isBasicOrIdle and seqTotal >= 0.35)
                    if isTelegraphedSkill and rem >= -0.25 and rem <= 8.0 then
                        local seqStart = BossEngine.seqStart or srvNow
                        local elapsed = M.max(0, srvNow - seqStart)
                        local pct = M.clamp((elapsed / M.max(seqTotal, 0.1)) * 100, 0, 100)
                        chargingDetected = true
                        chargeKind = isUltByDur and "Ultimate" or "Skill"
                        chargePct = M.max(chargePct, pct)
                        chargeRem = M.max(0, rem)
                        chargeSig = "imp_" .. tostring(atkSeq or M.floor(atkImpact * 10))
                        BossEngine.lastAttackCF = (typeof(atkCF) == "CFrame") and atkCF or CFrame.new(bPos, bPos + (bossObj.part.CFrame.LookVector * Vector3.new(1, 0, 1)))
                        BossEngine.lastAttackRad = isUltByDur and M.max(baseAtkRad, 78) or M.max(baseAtkRad, 62)
                        -- ALL bosses: ignore first 2 red frontal skills; dodge ONLY the yellow ultimate <1s before hit!
                        if isUltByDur then
                            if rem > 0.85 and (pct < 72 or rem > 1.05) then
                                inFirstHalfCharge = true
                            else
                                telegraphNow = true
                                dangerRadius = M.max(dangerRadius, BossEngine.lastAttackRad)
                                bestMeta = {center = hazardCenter, isUltimate = true, isBeam = false}
                                BossEngine.evadeUntil = M.max(BossEngine.evadeUntil, now + M.clamp(rem + 0.22, 0.22, 1.05))
                            end
                        end
                    end
                elseif atkSeq ~= nil then
                    if BossEngine.lastAttackSeq ~= nil and atkSeq ~= BossEngine.lastAttackSeq then
                        BossEngine.lastAttackSeq = atkSeq
                        if isUltAtk then
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargeSig = "seq_" .. tostring(atkSeq)
                            BossEngine.lastAttackCF = (typeof(atkCF) == "CFrame") and atkCF or bossObj.part.CFrame
                            BossEngine.lastAttackRad = M.max(baseAtkRad, 78)
                        end
                    elseif BossEngine.lastAttackSeq == nil then
                        BossEngine.lastAttackSeq = atkSeq
                    end
                end

                if numCharge ~= nil and isUltAtk then
                    local pct = M.clamp(numCharge * 100, 0, 100)
                    chargingDetected = true
                    chargeKind = "Ultimate"
                    chargePct = M.max(chargePct, pct)
                    if pct < 72 then
                        inFirstHalfCharge = true
                    else
                        telegraphNow = true; immediateNow = true
                        dangerRadius = M.max(dangerRadius, 78)
                        bestMeta = bestMeta or {center = hazardCenter, isUltimate = true, isBeam = false}
                    end
                end

                local wEntry = getBossWatchEntry(bossObj.model, now)
                for _, nv in ipairs(wEntry.nums) do
                    if nv and nv.Parent and tonumber(nv.Value) and nv.Value > 0 then
                        local ratio = (nv.Value <= 1.05) and nv.Value or (nv.Value / 100)
                        local pct = M.clamp(ratio * 100, 0, 100)
                        local nUlt = nv.Name:lower():find("ult") ~= nil
                        if nUlt then
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargePct = M.max(chargePct, pct)
                            if pct < 72 then inFirstHalfCharge = true
                            else
                                telegraphNow = true; immediateNow = true
                                dangerRadius = M.max(dangerRadius, M.max(baseAtkRad, 78))
                                bestMeta = bestMeta or {center = hazardCenter, isUltimate = true, isBeam = false}
                            end
                        end
                    end
                end
                for _, lbl in ipairs(wEntry.labels) do
                    if lbl and lbl.Parent and lbl.Visible and lbl.Text and lbl.Text ~= "" then
                        local tl = lbl.Text:gsub("<[^>]+>", " "):lower()
                        local pctNum = tonumber(tl:match("(%d+)%%"))
                        local lUlt = tl:find("ult") ~= nil or tl:find("meteor") ~= nil
                        if pctNum and lUlt then
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargePct = M.max(chargePct, M.clamp(pctNum, 0, 100))
                            if pctNum < 72 then inFirstHalfCharge = true
                            else
                                telegraphNow = true; immediateNow = true
                                dangerRadius = M.max(dangerRadius, 78)
                                bestMeta = bestMeta or {center = hazardCenter, isUltimate = true, isBeam = false}
                            end
                        end
                        -- Ignore bare "!" warning labels: they fire for red skills AND at 0% of yellow ultimate!
                    end
                end

                local humOrAc = bossObj.hum or bossObj.model:FindFirstChildWhichIsA("AnimationController", true)
                local animator = humOrAc and humOrAc:FindFirstChildOfClass("Animator")
                if animator then
                    for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                        local an = (tr.Animation and tr.Animation.Name or tr.Name):lower()
                        if not (an:find("idle", 1, true) or an:find("walk", 1, true) or an:find("run", 1, true)
                            or an:find("hover", 1, true) or an:find("punch", 1, true) or an:find("basic", 1, true))
                            and hasKw(an, ULT_ATK_KW) then
                            local seenT = dangerAnimSeen[tr]
                            if not seenT then seenT = now; dangerAnimSeen[tr] = now end
                            local len, pos = tonumber(tr.Length) or 0, tonumber(tr.TimePosition) or 0
                            local animPct = (len > 0) and M.clamp((pos / len) * 100, 0, 100) or M.clamp(((now - seenT) / 2.10) * 100, 0, 100)
                            local animRem = (len > 0) and M.max(0, len - pos) or M.max(0, 2.10 - (now - seenT))
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargePct = M.max(chargePct, animPct)
                            chargeRem = M.max(chargeRem, animRem)
                            chargeSig = chargeSig or ("anim_" .. tostring(tr) .. "_" .. M.floor(seenT * 10))
                            if animPct >= 72 or (len > 0 and animRem <= 0.80) then
                                telegraphNow = true; immediateNow = true
                                dangerRadius = M.max(dangerRadius, 78)
                                bestMeta = bestMeta or {center = bPos, isUltimate = true, isBeam = false}
                            else
                                inFirstHalfCharge = true
                            end
                        end
                    end
                end
            end)

            if (now - lastRootAoeScan) >= 0.25 then
                lastRootAoeScan = now
                local checkRoots = {workspace}
                local seenR = {[workspace] = true}
                if bossObj.model.Parent and bossObj.model.Parent ~= workspace and not seenR[bossObj.model.Parent] then
                    local pl = bossObj.model.Parent.Name:lower()
                    if pl ~= "map" and pl ~= "world" then
                        seenR[bossObj.model.Parent] = true
                        checkRoots[#checkRoots + 1] = bossObj.model.Parent
                    end
                end
                local wsEv = workspace:FindFirstChild("Events")
                if wsEv and not seenR[wsEv] then
                    seenR[wsEv] = true; checkRoots[#checkRoots + 1] = wsEv
                    for _, sub in ipairs(wsEv:GetChildren()) do
                        if not seenR[sub] then seenR[sub] = true; checkRoots[#checkRoots + 1] = sub end
                    end
                end
                for _, folderName in ipairs({"Effects", "VFX", "BossAttacks", "Attacks", "Skills", "BossSkills", "Warnings", "Telegraphs", "AOE", "Ultimates", "BossArena"}) do
                    local f = workspace:FindFirstChild(folderName)
                    if f and not seenR[f] then seenR[f] = true; checkRoots[#checkRoots + 1] = f end
                end

                local function tryTrackPart(d)
                    if d:IsA("BasePart") and not d.CanCollide and BossEngine.trackedDangerInsts[d] == nil then
                        local okD, rad, isImm, meta = BossEngine.isDangerPart(d, bossObj.model, bPos, bossFloorY)
                        if okD then
                            local wx, _, wz = getPartWorldBox(d)
                            BossEngine.trackedDangerInsts[d] = {
                                seen = BossEngine.spawnedPartTimes[d] or now,
                                immediate = isImm == true,
                                rad = rad,
                                initSz = M.max(wx, wz) * 0.5,
                                lastSz = M.max(wx, wz) * 0.5,
                                lastPos = d.Position,
                                lastChangeT = now,
                                meta = meta,
                            }
                        end
                    end
                end
                local function walkAoeRoot(container, depth)
                    if depth > 3 then return end
                    for _, d in ipairs(container:GetChildren()) do
                        if d:IsA("BasePart") then
                            tryTrackPart(d)
                        elseif (d:IsA("Model") or d:IsA("Folder")) and d ~= Player.Character and d ~= bossObj.model and not Players:GetPlayerFromCharacter(d) then
                            local dl = d.Name:lower()
                            if not EXACT_SKIP_MODELS[dl] and not hasKw(dl, PURE_SKIP_FOLDERS) then
                                walkAoeRoot(d, depth + 1)
                            end
                        end
                    end
                end
                for _, r in ipairs(checkRoots) do
                    walkAoeRoot(r, 1)
                end
            end

            local checkedRecent = 0
            for inst, spTime in pairs(BossEngine.recentSpawnedParts) do
                if not (inst and inst.Parent) or (now - spTime > 3.5) then
                    BossEngine.recentSpawnedParts[inst] = nil
                elseif BossEngine.trackedDangerInsts[inst] == nil then
                    checkedRecent += 1
                    local okD, rad, isImm, meta = BossEngine.isDangerPart(inst, bossObj.model, bPos, bossFloorY)
                    if okD then
                        local wx, _, wz = getPartWorldBox(inst)
                        BossEngine.trackedDangerInsts[inst] = {
                            seen = spTime,
                            immediate = isImm == true,
                            rad = rad,
                            initSz = M.max(wx, wz) * 0.5,
                            lastSz = M.max(wx, wz) * 0.5,
                            lastPos = inst.Position,
                            lastChangeT = now,
                            meta = meta,
                        }
                        BossEngine.recentSpawnedParts[inst] = nil
                    end
                    if checkedRecent >= 32 then break end
                else
                    BossEngine.recentSpawnedParts[inst] = nil
                end
            end

            local activePartList = {}
            local liveDangerBaseParts = {}

            for inst, info in pairs(BossEngine.trackedDangerInsts) do
                if not (inst and inst.Parent) or BossEngine.staticArenaParts[inst] then
                    BossEngine.trackedDangerInsts[inst] = nil
                else
                    local rec = (type(info) == "table") and info or {seen = now, immediate = true, rad = 48, initSz = 0, lastChangeT = now}
                    local stillLive = true
                    local curSz = 0
                    if inst:IsA("BasePart") then
                        local visCol = extractPartVisualColor(inst)
                        if (not visCol) or (inst.Position - bPos).Magnitude > 230 or inst.CanCollide then
                            stillLive = false
                            if not visCol then BossEngine.seenHiddenParts[inst] = true end
                        else
                            local wx, _, wz = getPartWorldBox(inst)
                            curSz = M.max(wx, wz) * 0.5
                            local moved = (rec.lastPos == nil) or ((inst.Position - rec.lastPos).Magnitude > 0.35)
                            local resized = (rec.lastSz == nil) or (M.abs(curSz - rec.lastSz) > 0.35)
                            if moved or resized then
                                rec.lastPos = inst.Position
                                rec.lastSz = curSz
                                rec.lastChangeT = now
                            end
                            -- RAINBOW / RARITY ARENA GUARD + HARD ANTI-STUCK GUARD:
                            -- 1) If a non-explicit part shifts hue into Rainbow/Rare/Epic/Common colors (plain/green/cyan/blue/purple), it is arena theme decor!
                            -- 2) No real boss telegraph stays continuously visible > 4.8s (or static > 2.6s without telegraph name).
                            -- Permanently blacklist into staticArenaParts so it NEVER false-triggers on current or future bosses!
                            local age = now - (rec.seen or now)
                            local staticAge = now - (rec.lastChangeT or rec.seen or now)
                            local isExplicit = (rec.meta and rec.meta.explicitName == true)
                            if (not isExplicit and isArenaThemeColor(visCol)) or age > 4.8 or (not isExplicit and staticAge > 2.6) then
                                BossEngine.staticArenaParts[inst] = true
                                stillLive = false
                            end
                        end
                    end
                    if stillLive then
                        if inst:IsA("BasePart") then
                            liveDangerBaseParts[#liveDangerBaseParts + 1] = inst
                        end
                        activePartList[#activePartList + 1] = {inst = inst, rec = rec, curSz = curSz}
                    else
                        BossEngine.trackedDangerInsts[inst] = nil
                    end
                end
            end
            BossEngine.activeDangerParts = liveDangerBaseParts

            for _, item in ipairs(activePartList) do
                local inst, rec, curSz = item.inst, item.rec, item.curSz
                local isYellowPart = (rec.meta and rec.meta.isYellowCircle == true)
                local isUltPart = isYellowPart or (rec.meta and rec.meta.isUltimate == true)
                -- ALL bosses: strictly dodge ONLY the yellow ultimate AOE (never the 2 red frontal skills)!
                if isUltPart then
                    local rad = inst:IsA("BasePart") and M.clamp(curSz + 22, 48, 124) or (rec.rad or 56)
                    local isImm = rec.immediate == true
                    local ringPct = nil

                    if inst:IsA("BasePart") and #activePartList >= 2 then
                        for _, other in ipairs(activePartList) do
                            local otherYellow = (other.rec.meta and other.rec.meta.isYellowCircle == true)
                            if other.inst ~= inst and otherYellow == isYellowPart and other.inst:IsA("BasePart") then
                                local dxO = other.inst.Position.X - inst.Position.X
                                local dzO = other.inst.Position.Z - inst.Position.Z
                                if (dxO * dxO + dzO * dzO) <= (28 * 28) then
                                    if other.curSz > curSz * 1.04 then
                                        rad = M.max(rad, M.clamp(other.curSz + 24, 48, 128))
                                        ringPct = M.clamp((curSz / M.max(other.curSz, 0.1)) * 100, 0, 100)
                                    elseif curSz > other.curSz * 1.04 then
                                        rad = M.max(rad, M.clamp(curSz + 24, 48, 128))
                                        ringPct = M.clamp((other.curSz / M.max(curSz, 0.1)) * 100, 0, 100)
                                    end
                                end
                            end
                        end
                    end

                    local partAge = now - (rec.seen or now)
                    chargeKind = "Ultimate"
                    chargingDetected = true
                    local estDur = 2.30
                    if ringPct ~= nil then
                        chargePct = M.max(chargePct, ringPct)
                        chargeRem = M.max(chargeRem, M.max(0, (1 - ringPct / 100) * estDur))
                    else
                        local estPct = M.clamp((partAge / estDur) * 100, 5, 100)
                        chargePct = M.max(chargePct, estPct)
                        chargeRem = M.max(chargeRem, M.max(0, estDur - partAge))
                    end
                    chargeSig = chargeSig or ("part_" .. tostring(M.floor((rec.seen or now) * 2)))

                    -- Dodge REALLY CLOSE to ultimate impact (~<=0.85s before hit: >=72% dual-ring fill or >=1.38s single-disc age)!
                    local readyToDodge = false
                    if isImm and not isYellowPart then
                        readyToDodge = true
                    elseif ringPct ~= nil then
                        readyToDodge = (ringPct >= 72)
                    else
                        readyToDodge = (partAge >= 1.42)
                    end

                    if readyToDodge then
                        telegraphNow = true
                        if rad >= dangerRadius then
                            dangerRadius = rad
                            bestMeta = {
                                center = inst:IsA("BasePart") and inst.Position or (rec.meta and rec.meta.center or bPos),
                                isUltimate = true,
                                isBeam = false,
                                beamDir = nil,
                                part = inst:IsA("BasePart") and inst or nil,
                            }
                        end
                        immediateNow = true
                    end
                end
            end

            if telegraphNow then
                BossEngine.wasTelegraphActive = true
                if immediateNow then BossEngine.wasImmediateHazard = true end
                BossEngine.evadeUntil = M.max(BossEngine.evadeUntil, now + 0.22)
            elseif BossEngine.wasTelegraphActive then
                BossEngine.wasTelegraphActive = false
                local holdDur = BossEngine.wasImmediateHazard and 0.24 or 0.20
                BossEngine.wasImmediateHazard = false
                BossEngine.postAttackHoldUntil = M.max(BossEngine.postAttackHoldUntil, now + holdDur)
            end

            cachedAoeState = telegraphNow or (now < BossEngine.aoeFlagUntil) or (now < BossEngine.postAttackHoldUntil) or (now < BossEngine.evadeUntil) or (now < (BossEngine.evadeMinUntil or 0))
            if dangerRadius > 0 then cachedAoeRad = M.clamp(dangerRadius, 60, 134) end
            if bestMeta then
                cachedHazardMeta = bestMeta
            elseif not cachedAoeState then
                cachedHazardMeta = nil
                BossEngine.lastAttackCF = nil
                BossEngine.lastAttackRad = 0
            end

            if chargingDetected or cachedAoeState then
                if bestMeta and bestMeta.isUltimate then chargeKind = "Ultimate" end
                registerBossChargeStart(chargeKind, chargeSig, now)
                BossEngine.isCharging = true
                BossEngine.chargeKind = chargeKind
                BossEngine.chargePct = M.clamp(M.floor(chargePct + 0.5), 0, 100)
                BossEngine.chargeRemSec = chargeRem
            else
                if BossEngine.isCharging then
                    BossEngine.chargeEndT = now
                end
                BossEngine.isCharging = false
                BossEngine.chargePct = 0
                BossEngine.chargeRemSec = 0
                BossEngine.chargeSigKey = nil
            end
        else
            cachedAoeState = (now < BossEngine.aoeFlagUntil) or (now < BossEngine.postAttackHoldUntil) or (now < BossEngine.evadeUntil)
        end

        return cachedAoeState, cachedAoeRad, cachedHazardMeta
    end

    local bossPunchAcc = 1.0
    local bossHandRight = true

    local function runFastBossBurst(dt, target)
        if not (target and target.model and target.model.Parent) then return end
        local _, liveHp = readBossHealth(target.model, target.bodyStats)
        if liveHp <= 0 then return end

        local pingHeadroom = 0
        if Telemetry and Telemetry.livePing and Telemetry.baselinePing then
            pingHeadroom = Telemetry.livePing - Telemetry.baselinePing
        end
        local punchRate
        local maxStrikes = 2
        if target.hasDamageHitbox then
            punchRate = (pingHeadroom > 95) and 14.0 or 24.0
        else
            punchRate = (pingHeadroom > 95) and 10.0 or 16.0
        end
        bossPunchAcc += punchRate * M.min(dt, 0.05)
        local strikes = M.min(M.floor(bossPunchAcc), maxStrikes)
        if strikes > 0 then
            bossPunchAcc -= strikes
            for s = 1, strikes do
                local _, curHP = readBossHealth(target.model, target.bodyStats)
                if curHP <= 0 then break end
                bossHandRight = not bossHandRight
                Combat.executeStrike(bossHandRight, target.hasDamageHitbox and 2 or 1, s > 1, target)
                if Telemetry then
                    Telemetry.punchesTotal += 1
                    Telemetry.recordEvent(Telemetry.punchTracker, 1)
                end
            end
        end
    end

    local function isViewOnlyPromptOrChest(ch)
        local nl = ch.Name:lower()
        local nameHasOpen = (nl:find("open") or nl:find("claim") or nl:find("collect")) ~= nil
        if (nl:find("view") or nl:find("preview") or nl:find("showcase")) and not nameHasOpen then
            return true
        end
        local hasView, hasOpen = false, nameHasOpen
        for _, d in ipairs(ch:GetDescendants()) do
            if d:IsA("ProximityPrompt") then
                local pt = ((d.ActionText or "") .. " " .. (d.ObjectText or "") .. " " .. d.Name):lower()
                if pt:find("open") or pt:find("claim") or pt:find("collect") then
                    hasOpen = true
                elseif pt:find("view") or pt:find("preview") then
                    hasView = true
                end
            elseif d:IsA("TextLabel") and d.Text and d.Text ~= "" then
                local lt = d.Text:gsub("<[^>]+>", " "):lower()
                if lt:find("open") or lt:find("claim") or lt:find("collect") then
                    hasOpen = true
                elseif lt:find("view reward") or lt:find("preview") then
                    hasView = true
                end
            end
        end
        return hasView and not hasOpen
    end

    local function isPromptCollectable(pp)
        if not (pp and pp.Parent and pp:IsA("ProximityPrompt")) then return false end
        if pp.Enabled == false then return false end
        local pt = ((pp.ActionText or "") .. " " .. (pp.ObjectText or "") .. " " .. pp.Name):lower()
        if (pt:find("view") or pt:find("preview") or pt:find("showcase")) and not (pt:find("open") or pt:find("claim") or pt:find("collect")) then
            return false
        end
        return true
    end

    local function isNonBossStaticChest(strLow)
        if not strLow or strLow == "" then return false end
        if strLow:find("boss", 1, true) then return false end
        return (strLow:find("shop", 1, true) or strLow:find("store", 1, true) or strLow:find("vip", 1, true)
            or strLow:find("group", 1, true) or strLow:find("daily", 1, true) or strLow:find("king", 1, true)
            or strLow:find("legends", 1, true) or strLow:find("mythical", 1, true) or strLow:find("enchanted", 1, true)
            or strLow:find("golden", 1, true) or strLow:find("magma", 1, true) or strLow:find("frost", 1, true)) ~= nil
    end

    local function getPromptPartAndHost(pp)
        if not (pp and pp.Parent) then return nil, nil, nil end
        local p = pp.Parent
        local part, pos = nil, nil
        if p:IsA("Attachment") then
            pos = p.WorldPosition
            if p.Parent and p.Parent:IsA("BasePart") then part = p.Parent end
        elseif p:IsA("BasePart") then
            part = p; pos = p.Position
        elseif p:IsA("Model") then
            part = p.PrimaryPart or p:FindFirstChild("Main", true) or p:FindFirstChildWhichIsA("BasePart", true)
            pos = part and part.Position or nil
        end
        if not part then return nil, nil, nil end
        local host = part:FindFirstAncestorOfClass("Model")
        if host and (host == workspace or host == Player.Character or host.Name:lower():find("arena", 1, true) or host.Name:lower() == "map") then
            host = part
        end
        return host or part, part, pos or part.Position
    end

    local function hasActiveCollectablePrompt(inst)
        if not (inst and inst.Parent) then return nil end
        if inst:IsA("ProximityPrompt") then
            return isPromptCollectable(inst) and inst or nil
        end
        for _, d in ipairs(inst:GetDescendants()) do
            if d:IsA("ProximityPrompt") and isPromptCollectable(d) then
                return d
            end
        end
        return nil
    end

    local function findNearbyBossChest(refPos, strictBossOnly)
        if not refPos then return nil, nil, nil end
        local now = M.clock()
        local bestChest, bestPart, bestPrompt, bestScore = nil, nil, nil, -1e9
        local seenInst = {}

        local function isIgnored(inst)
            if not inst then return false end
            local untilT = BossEngine.ignoredChests[inst]
            return untilT ~= nil and now < untilT
        end

        local function considerPrompt(pp)
            if not isPromptCollectable(pp) or isIgnored(pp) then return end
            local host, part, pPos = getPromptPartAndHost(pp)
            if not (host and part and pPos) or host == Player.Character or isIgnored(host) then return end

            local objTxt = tostring(pp.ObjectText or ""):lower()
            local actTxt = tostring(pp.ActionText or ""):lower()
            local ppName = pp.Name:lower()
            local hostName = host.Name:lower()
            local partName = part.Name:lower()
            local ancName = (host.Parent and host.Parent.Name or ""):lower()
            local combined = objTxt .. " " .. actTxt .. " " .. ppName .. " " .. hostName .. " " .. partName

            if isNonBossStaticChest(objTxt .. " " .. hostName .. " " .. partName) then return end
            if isViewOnlyPromptOrChest(host) and not (actTxt:find("claim", 1, true) or actTxt:find("open", 1, true) or actTxt:find("collect", 1, true)) then
                return
            end

            local hasBossWord = (combined:find("boss", 1, true) ~= nil) or (ancName:find("boss", 1, true) ~= nil)
            local hasChestOrReward = (combined:find("chest", 1, true) ~= nil)
                or (combined:find("claim reward", 1, true) ~= nil)
                or (combined:find("loot", 1, true) ~= nil)
                or (actTxt:find("claim", 1, true) ~= nil)
                or (actTxt:find("collect", 1, true) ~= nil)
            local hasClaimAction = (actTxt:find("claim", 1, true) or actTxt:find("open", 1, true) or actTxt:find("collect", 1, true)) ~= nil

            if strictBossOnly and not (hasBossWord and hasChestOrReward) then
                return
            end
            if not (hasChestOrReward and (hasBossWord or hasClaimAction)) then
                return
            end

            local dist = (pPos - refPos).Magnitude
            local maxRange = hasBossWord and 260 or 145
            if dist > maxRange then return end

            local score = (hasBossWord and 5000 or 1000) + (hasClaimAction and 800 or 0) - dist
            if score > bestScore then
                bestScore = score
                bestChest = host
                bestPart = part
                bestPrompt = pp
            end
        end

        local function considerChest(ch)
            if not (ch and ch.Parent and (ch:IsA("Model") or ch:IsA("BasePart")) and ch ~= Player.Character) then return end
            if seenInst[ch] or isIgnored(ch) then return end
            seenInst[ch] = true
            local nl = ch.Name:lower()
            local isTagged = CollectionService and (
                CollectionService:HasTag(ch, "BossEventChest")
                or CollectionService:HasTag(ch, "BossChest")
                or CollectionService:HasTag(ch, "RewardChest")
            )
            local isBossNamed = nl:find("boss", 1, true) ~= nil
            local isChestNamed = (nl:find("chest", 1, true) or nl:find("loot", 1, true) or nl:find("drop", 1, true)) ~= nil
            if (isTagged or isChestNamed) and not isNonBossStaticChest(nl) and not isViewOnlyPromptOrChest(ch) then
                if strictBossOnly and not (isTagged or isBossNamed) then return end
                local pp = hasActiveCollectablePrompt(ch)
                if pp and isIgnored(pp) then return end
                local part = ch:IsA("BasePart") and ch or (ch.PrimaryPart or ch:FindFirstChild("Main", true) or ch:FindFirstChildWhichIsA("BasePart", true))
                if part then
                    local dist = (part.Position - refPos).Magnitude
                    local maxR = (isTagged or isBossNamed) and 240 or 150
                    if dist <= maxR then
                        local score = ((isTagged or isBossNamed) and 4000 or 600) + (pp and 1200 or 0) - dist
                        if score > bestScore then
                            bestScore = score
                            bestChest = ch
                            bestPart = part
                            bestPrompt = pp
                        end
                    end
                end
            end
        end

        if CollectionService then
            for _, cTag in ipairs({"BossEventChest", "BossChest", "RewardChest"}) do
                local okC, tagged = pcall(CollectionService.GetTagged, CollectionService, cTag)
                if okC and tagged then
                    for _, tc in ipairs(tagged) do
                        if tc:IsA("ProximityPrompt") then considerPrompt(tc)
                        else considerChest(tc) end
                    end
                end
            end
        end

        local deepRoots = {}
        local wsEv = workspace:FindFirstChild("Events")
        if wsEv then deepRoots[#deepRoots + 1] = wsEv end
        for _, fn in ipairs({"Chests", "BossArena", "BossEvent", "bossMaps", "BossMaps", "EventArena", "BossChests"}) do
            local c = workspace:FindFirstChild(fn)
            if c then deepRoots[#deepRoots + 1] = c end
        end
        for _, cont in ipairs(deepRoots) do
            for _, d in ipairs(cont:GetDescendants()) do
                if d:IsA("ProximityPrompt") then considerPrompt(d)
                elseif d:IsA("Model") or d:IsA("BasePart") then considerChest(d) end
            end
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            if ch:IsA("Model") or ch:IsA("BasePart") then considerChest(ch) end
        end

        -- Full workspace ProximityPrompt sweep fallback (catches Beach Boss chests nested inside Map/Islands/Beach/Arena!)
        if not bestPrompt then
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("ProximityPrompt") then
                    considerPrompt(d)
                end
            end
        end

        return bestChest, bestPart, bestPrompt
    end

    local function triggerPromptAllMethods(pp, attemptNum)
        if not isPromptCollectable(pp) then return false end
        pcall(function()
            pp.HoldDuration = 0
            pp.RequiresLineOfSight = false
            if (tonumber(pp.MaxActivationDistance) or 0) < 45 then
                pp.MaxActivationDistance = 45
            end
        end)
        if fireproximityprompt then
            if (attemptNum % 2) == 1 then
                pcall(fireproximityprompt, pp)
            else
                pcall(fireproximityprompt, pp, 1)
                pcall(fireproximityprompt, pp)
            end
        end
        pcall(function()
            pp:InputHoldBegin()
            task.delay(0.07, function()
                pcall(pp.InputHoldEnd, pp)
            end)
        end)
        -- Backup: VirtualInputManager key press for prompts gated on native client input
        if (attemptNum % 3) == 0 then
            pcall(function()
                local kc = pp.KeyboardKeyCode
                if kc and kc ~= Enum.KeyCode.Unknown then
                    local vim = SafeService("VirtualInputManager")
                    if vim then
                        vim:SendKeyEvent(true, kc, false, game)
                        task.delay(0.08, function()
                            pcall(vim.SendKeyEvent, vim, false, kc, false, game)
                        end)
                    end
                end
            end)
        end
        return true
    end

    local function collectBossChest(chest, chestPart, chestPrompt, root, now)
        if not (chest and chest.Parent and chestPart and root) then return end
        local curT = now or M.clock()
        if (curT - (BossEngine.chestLastTriggerT or 0)) < 0.16 then return end
        BossEngine.chestLastTriggerT = curT
        BossEngine.chestTriggerCount = (BossEngine.chestTriggerCount or 0) + 1
        local attempt = BossEngine.chestTriggerCount

        local firedPrompt = false
        if chestPrompt and isPromptCollectable(chestPrompt) then
            firedPrompt = triggerPromptAllMethods(chestPrompt, attempt)
        end
        for _, d in ipairs(chest:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d ~= chestPrompt and isPromptCollectable(d) then
                if triggerPromptAllMethods(d, attempt) then firedPrompt = true end
            end
        end
        if chestPart:IsA("BasePart") then
            for _, ch in ipairs(chestPart:GetChildren()) do
                if ch:IsA("ProximityPrompt") and ch ~= chestPrompt and isPromptCollectable(ch) then
                    if triggerPromptAllMethods(ch, attempt) then firedPrompt = true end
                end
            end
        end

        if not chest.Parent then return end
        if fireclickdetector then
            for _, d in ipairs(chest:GetDescendants()) do
                if d:IsA("ClickDetector") then pcall(fireclickdetector, d) end
            end
            if chestPart:IsA("BasePart") then
                local cd = chestPart:FindFirstChildOfClass("ClickDetector")
                if cd then pcall(fireclickdetector, cd) end
            end
        end

        if not chest.Parent then return end
        if not firedPrompt or (attempt >= 3 and (attempt % 2 == 1)) then
            if #Remotes.chestRemotes == 0 then Remotes.refresh(false) end
            for _, crem in ipairs(Remotes.chestRemotes) do
                if crem and crem.Parent then
                    if crem:IsA("RemoteFunction") then
                        task.spawn(pcall, crem.InvokeServer, crem, chest.Name)
                        task.spawn(pcall, crem.InvokeServer, crem, chest)
                    else
                        pcall(crem.FireServer, crem, chest.Name)
                        pcall(crem.FireServer, crem, chest)
                    end
                end
            end
        end

        if not chest.Parent then return end
        if firetouchinterest then
            pcall(firetouchinterest, root, chestPart, 0)
            pcall(firetouchinterest, root, chestPart, 1)
            for _, d in ipairs(chest:GetDescendants()) do
                if d:IsA("BasePart") and d ~= chestPart then
                    pcall(firetouchinterest, root, d, 0)
                    pcall(firetouchinterest, root, d, 1)
                end
            end
        end
    end

    function BossEngine.returnToOrigin()
        BossEngine.collectingChest = false
        BossEngine.trackedChest = nil
        BossEngine.trackedChestPrompt = nil
        BossEngine.chestFoundAt = 0
        BossEngine.chestTriggerCount = 0
        BossEngine.lastHoverCF = nil
        if BossEngine.savedOriginCF then
            local char = Player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = BossEngine.savedOriginCF
            end
            BossEngine.savedOriginCF = nil
        end
    end

    function BossEngine.maintainHold()
        if not (Config.Active and Config.AutoKillBoss) then return end
        local holdCF = BossEngine.evadingAOE and BossEngine.evadeHoldCF or BossEngine.lastHoverCF
        if not holdCF then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if root then
            if BossEngine.arenaFloorY then
                local minY = BossEngine.arenaFloorY + getCharHipOffset(hum, root) + 2.0
                if holdCF.Position.Y < minY then
                    holdCF = CFrame.new(holdCF.Position.X, minY, holdCF.Position.Z) * (holdCF - holdCF.Position)
                end
            end
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = holdCF
        end
    end

    function BossEngine.stepFastPunch(dt)
        if not (Config.Active and Config.AutoKillBoss and not BossEngine.evadingAOE and not BossEngine.collectingChest) then return end
        local tgt = BossEngine.currentTargetObj
        local m = BossEngine.currentBossModel
        if tgt and m and m.Parent then
            if BossEngine.tweenStartPos ~= nil then
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                local refPart = (tgt.hitParts and tgt.hitParts[1]) or tgt.part or tgt.head
                if not (root and refPart and refPart.Parent and (refPart.Position - root.Position).Magnitude <= 75) then
                    return
                end
            end
            runFastBossBurst(dt, tgt)
        end
    end

    function BossEngine.step(dt)
        local now = M.clock()
        if not (Config.Active and Config.AutoKillBoss) then
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.evadeMinUntil = 0
            BossEngine.reDodgeLockUntil = 0
            BossEngine.smoothHoverY = nil
            BossEngine.arenaCenter = nil
            BossEngine.arenaFloorY = nil
            BossEngine.isCharging = false
            BossEngine.chargePct = 0
            BossEngine.chargeRemSec = 0
            BossEngine.chargeSigKey = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.wasTelegraphActive = false
            BossEngine.wasImmediateHazard = false
            BossEngine.postAttackHoldUntil = 0
            BossEngine.lastHoverCF = nil
            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = false
            BossEngine.currentBossModel = nil
            BossEngine.currentBossHum = nil
            BossEngine.currentTargetObj = nil
            BossEngine.prevEngagedModel = nil
            BossEngine.prevEngagedHP = nil
            BossEngine.statusText = "Action: Inactive"
            if BossEngine.noClipChar then BossEngine.restoreNoClip() end
            return
        end

        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum and hum.Health > 0) then
            BossEngine.lastHoverCF = nil
            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = false
            BossEngine.currentTargetObj = nil
            BossEngine.statusText = "Action: Waiting for Character..."
            return
        end

        applyBossNoClip(char, true)
        Combat.refreshTargets(root.Position, false)

        if BossEngine.lastTrackedBossModel then
            local tracked = BossEngine.lastTrackedBossModel
            local _, lastHP, lastMax, wasPending = readBossHealth(tracked, nil, true)
            local actuallyDead = (not wasPending and lastMax > 0 and lastHP <= 0)
            local despawned = (not tracked.Parent) and not actuallyDead
            if actuallyDead or despawned then
                local engagedDur = now - (BossEngine.engagedAt or now)
                local likelyKilledOnDespawn = despawned and (BossEngine.prevEngagedModel == tracked) and (engagedDur >= 0.35)
                if (actuallyDead or likelyKilledOnDespawn) and not BossEngine.countedDead[tracked] then
                    BossEngine.countedDead[tracked] = true
                    if BossEngine.prevEngagedModel == tracked and BossEngine.prevEngagedHP and BossEngine.prevEngagedHP > 0 then
                        BossEngine.damageDealt += BossEngine.prevEngagedHP
                        local instDps = BossEngine.prevEngagedHP / M.max(dt, 0.016)
                        BossEngine.liveDps += (instDps - BossEngine.liveDps) * 0.35
                    end
                    BossEngine.kills += 1
                    BossEngine.normalKills += 1
                    recordBeachBossKilledInServer()
                end
                -- Always check for a boss reward chest after boss dies OR despawns (Beach Boss often destroys the model on kill before HP reads 0!)
                if actuallyDead or likelyKilledOnDespawn then
                    BossEngine.collectingChest = true
                    BossEngine.chestWaitUntil = now + 3.2
                    BossEngine.chestFoundAt = 0
                    BossEngine.chestTriggerCount = 0
                    BossEngine.chestLastScanT = -100
                    BossEngine.trackedChest = nil
                    BossEngine.trackedChestPrompt = nil
                end
                BossEngine.lastTrackedBossModel = nil
                BossEngine.evadingAOE = false
                BossEngine.evadeHoldCF = nil
                BossEngine.arenaCenter = nil
                BossEngine.arenaFloorY = nil
                BossEngine.isCharging = false
                BossEngine.chargePct = 0
                BossEngine.chargeRemSec = 0
                BossEngine.chargeSigKey = nil
                BossEngine.dodgeEscapeDir = nil
                BossEngine.tweenStartPos = nil
                BossEngine.hasLandedOnHead = false
                BossEngine.evadeUntil = 0
                BossEngine.aoeFlagUntil = 0
                BossEngine.wasTelegraphActive = false
                BossEngine.wasImmediateHazard = false
                BossEngine.postAttackHoldUntil = 0
                BossEngine.lastAtkImpact = nil
                BossEngine.seqStart = nil
                BossEngine.seqTotal = nil
                BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"})
                if BossEngine.prevEngagedModel == tracked then
                    BossEngine.prevEngagedModel = nil
                    BossEngine.prevEngagedHP = nil
                end
                Combat.refreshTargets(root.Position, true)
            end
        end

        if BossEngine.collectingChest then
            BossEngine.tweenStartPos = nil
            local finishChestPhase = function(msg)
                BossEngine.collectingChest = false
                BossEngine.trackedChest = nil
                BossEngine.trackedChestPrompt = nil
                BossEngine.chestFoundAt = 0
                BossEngine.chestTriggerCount = 0
                BossEngine.lastHoverCF = nil
                local nextBoss = getSelectedBossObj()
                if nextBoss then
                    BossEngine.statusText = msg .. " — Next Boss"
                else
                    BossEngine.returnToOrigin()
                    BossEngine.statusText = msg .. " — Returned to Origin"
                end
            end

            -- If tracked chest or its ProximityPrompt disappeared/disabled after triggering, claim succeeded!
            if BossEngine.trackedChest then
                local chestGone = not BossEngine.trackedChest.Parent
                local promptDone = (BossEngine.trackedChestPrompt ~= nil)
                    and ((not BossEngine.trackedChestPrompt.Parent) or (BossEngine.trackedChestPrompt.Enabled == false))
                if chestGone or promptDone then
                    finishChestPhase("Action: Boss Chest Claimed")
                    return
                end
            end

            local chest, chestPart, chestPrompt = BossEngine.trackedChest, nil, BossEngine.trackedChestPrompt
            if chest and chest.Parent then
                if chestPrompt and chestPrompt.Parent then
                    local _, pPart = getPromptPartAndHost(chestPrompt)
                    chestPart = pPart
                end
                if not chestPart then
                    chestPart = chest:IsA("BasePart") and chest or (chest.PrimaryPart or chest:FindFirstChild("Main", true) or chest:FindFirstChildWhichIsA("BasePart", true))
                end
            else
                chest, chestPart, chestPrompt = nil, nil, nil
                if (now - (BossEngine.chestLastScanT or 0)) >= 0.12 then
                    BossEngine.chestLastScanT = now
                    local refP = BossEngine.lastBossDeathPos or root.Position
                    chest, chestPart, chestPrompt = findNearbyBossChest(refP, false)
                    if not chest and BossEngine.lastBossDeathPos and (root.Position - BossEngine.lastBossDeathPos).Magnitude > 40 then
                        chest, chestPart, chestPrompt = findNearbyBossChest(root.Position, true)
                    end
                end
            end

            if chest and chestPart then
                if BossEngine.trackedChest ~= chest then
                    BossEngine.trackedChest = chest
                    BossEngine.trackedChestPrompt = chestPrompt or hasActiveCollectablePrompt(chest)
                    BossEngine.chestFoundAt = now
                    BossEngine.chestTriggerCount = 0
                    BossEngine.chestWaitUntil = M.max(BossEngine.chestWaitUntil, now + 4.0)
                elseif not BossEngine.trackedChestPrompt then
                    BossEngine.trackedChestPrompt = chestPrompt or hasActiveCollectablePrompt(chest)
                end
                local cPos = chestPart.Position + Vector3.new(0, 2.5, 0)
                local cCF = CFrame.new(cPos)
                BossEngine.lastHoverCF = cCF
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = cCF
                collectBossChest(chest, chestPart, BossEngine.trackedChestPrompt, root, now)

                local doneNow = (not chest.Parent)
                    or (BossEngine.trackedChestPrompt ~= nil and ((not BossEngine.trackedChestPrompt.Parent) or (BossEngine.trackedChestPrompt.Enabled == false)))
                if doneNow then
                    finishChestPhase("Action: Boss Chest Claimed")
                    return
                elseif now >= BossEngine.chestWaitUntil then
                    BossEngine.ignoredChests[chest] = now + 25
                    if BossEngine.trackedChestPrompt then BossEngine.ignoredChests[BossEngine.trackedChestPrompt] = now + 25 end
                    finishChestPhase("Action: Chest Timeout")
                    return
                end
                BossEngine.statusText = "Action: Claiming Boss Chest..."
                return
            else
                if now >= BossEngine.chestWaitUntil then
                    finishChestPhase("Action: No Chest Found")
                    return
                else
                    BossEngine.statusText = "Action: Waiting for Boss Chest..."
                    return
                end
            end
        end

        local target = getSelectedBossObj()
        if not target then
            -- If an unclaimed Boss Chest is already sitting in the arena (e.g., player killed boss right before enabling or prompt spawned late), claim it!
            if (now - (BossEngine.chestLastScanT or 0)) >= 0.65 then
                BossEngine.chestLastScanT = now
                local refP = BossEngine.lastBossDeathPos or root.Position
                local idleChest, idlePart, idlePrompt = findNearbyBossChest(refP, true)
                if not idleChest and refP ~= root.Position then
                    idleChest, idlePart, idlePrompt = findNearbyBossChest(root.Position, true)
                end
                if idleChest and idlePart then
                    if not BossEngine.savedOriginCF then BossEngine.savedOriginCF = root.CFrame end
                    BossEngine.collectingChest = true
                    BossEngine.trackedChest = idleChest
                    BossEngine.trackedChestPrompt = idlePrompt or hasActiveCollectablePrompt(idleChest)
                    BossEngine.chestFoundAt = now
                    BossEngine.chestTriggerCount = 0
                    BossEngine.chestWaitUntil = now + 4.0
                    BossEngine.statusText = "Action: Claiming Boss Chest..."
                    return
                end
            end

            BossEngine.evadingAOE = false
            BossEngine.dodgeEscapeDir = nil
            BossEngine.tweenStartPos = nil
            BossEngine.currentBossModel = nil
            BossEngine.currentBossHum = nil
            BossEngine.currentTargetObj = nil
            BossEngine.lastHoverCF = nil
            BossEngine.liveDps = BossEngine.liveDps * 0.90
            local alt = Combat.bossTargets[1]
            if Config.SelectedBoss == "All Bosses (Auto)" and shouldSkipBeachOnHop() then
                BossEngine.statusText = "Action: Skipped Beach Boss (Killed on Another Server — Waiting Next Cycle)"
            elseif alt then
                local altKind = alt.tierWord or "Boss"
                BossEngine.statusText = M.fmtStr("Action: Waiting %s (Spawned: [%s] %s)", tostring(Config.SelectedBoss), altKind, alt.name)
            else
                BossEngine.statusText = M.fmtStr("Action: Waiting for %s...", tostring(Config.SelectedBoss))
            end
            return
        end

        if not BossEngine.savedOriginCF then
            BossEngine.savedOriginCF = root.CFrame
        end
        if BossEngine.prevEngagedModel ~= target.model then
            bossPunchAcc = 1.0
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.evadeUntil = 0
            BossEngine.aoeFlagUntil = 0
            BossEngine.postAttackHoldUntil = 0
            BossEngine.wasTelegraphActive = false
            BossEngine.wasImmediateHazard = false
            BossEngine.isCharging = false
            BossEngine.chargePct = 0
            BossEngine.chargeRemSec = 0
            BossEngine.chargeSigKey = nil
            BossEngine.lastAtkImpact = nil
            BossEngine.lastAttackSeq = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = false
            BossEngine.arenaFloorY = nil
            BossEngine.arenaCenter = nil
            BossEngine.smoothHoverY = nil
            BossEngine.evadeMinUntil = 0
            BossEngine.reDodgeLockUntil = 0
            BossEngine.lastFloorRayT = -100
            BossEngine.lastAttackCF = nil
            BossEngine.lastAttackRad = 0
            BossEngine.lastSafeSpot = nil
            BossEngine.activeDangerParts = {}
            BossEngine.engagedAt = now
            BossEngine.streamSettleUntil = now + 0.65
            BossEngine.pendingPostSettleSnap = true
            BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"})
            BossEngine.recentSpawnedParts = setmetatable({}, {__mode = "k"})
            -- Keep BossEngine.staticArenaParts PERSISTENT across boss spawns so Beach Arena parts
            -- already learned during Common/Rare/Epic/Legendary/Mythic/Rainbow never re-trigger when recolored!
            BossEngine.seenHiddenParts = setmetatable({}, {__mode = "k"})
            local bP = target.part.Position
            local function snapshotArenaBaseline(container, depth)
                if depth > 6 then return end
                for _, ch in ipairs(container:GetChildren()) do
                    if ch:IsA("BasePart") and not ch.CanCollide then
                        local dp = ch.Position
                        local d2 = (dp.X - bP.X) ^ 2 + (dp.Z - bP.Z) ^ 2
                        if d2 <= (230 * 230) then
                            local nl = ch.Name:lower()
                            if not isExplicitTelegraphName(nl) then
                                local visCol, hasSurf = extractPartVisualColor(ch)
                                if visCol then
                                    local h, s, v = visCol:ToHSV()
                                    local isActiveWarnColor = ((h <= 0.08 or h >= 0.82) and s >= 0.40 and v >= 0.45)
                                        or ((h > 0.08 and h <= 0.19) and s >= 0.48 and v >= 0.50)
                                    local isWarnStyle = (ch.Material == Enum.Material.Neon or ch.Transparency >= 0.18 or hasSurf)
                                    local wx, wy, wz = getPartWorldBox(ch)
                                    local isFlatWarn = (wy <= 6.0 and M.max(wx, wz) >= 16.0)
                                    if not (isActiveWarnColor and isWarnStyle and isFlatWarn) then
                                        BossEngine.staticArenaParts[ch] = true
                                    end
                                else
                                    BossEngine.seenHiddenParts[ch] = true
                                end
                            end
                        end
                    elseif (ch:IsA("Model") or ch:IsA("Folder")) and ch ~= target.model and ch ~= Player.Character and not Players:GetPlayerFromCharacter(ch) then
                        local nl = ch.Name:lower()
                        if not hasKw(nl, PURE_SKIP_FOLDERS) then
                            snapshotArenaBaseline(ch, depth + 1)
                        end
                    end
                end
            end
            pcall(snapshotArenaBaseline, workspace, 1)
        elseif BossEngine.pendingPostSettleSnap and now >= (BossEngine.streamSettleUntil or 0) then
            BossEngine.pendingPostSettleSnap = false
            -- One-time post-theme-transition snapshot (only if boss is not actively charging a skill)
            -- catches Beach Arena rarity overlays (Gold/Red/Rainbow) that fade in right after a boss spawns!
            if not BossEngine.isCharging and not BossEngine.evadingAOE then
                local bP = target.part.Position
                local function snapThemePost(container, depth)
                    if depth > 6 then return end
                    for _, ch in ipairs(container:GetChildren()) do
                        if ch:IsA("BasePart") and not ch.CanCollide and not BossEngine.staticArenaParts[ch] and BossEngine.trackedDangerInsts[ch] == nil then
                            local dp = ch.Position
                            local d2 = (dp.X - bP.X) ^ 2 + (dp.Z - bP.Z) ^ 2
                            if d2 <= (230 * 230) then
                                local nl = ch.Name:lower()
                                if not isExplicitTelegraphName(nl) then
                                    local visCol, hasSurf = extractPartVisualColor(ch)
                                    if visCol then
                                        local h, s, v = visCol:ToHSV()
                                        local isActiveWarnColor = ((h <= 0.08 or h >= 0.82) and s >= 0.40 and v >= 0.45)
                                            or ((h > 0.08 and h <= 0.19) and s >= 0.48 and v >= 0.50)
                                        local isWarnStyle = (ch.Material == Enum.Material.Neon or ch.Transparency >= 0.18 or hasSurf)
                                        local wx, wy, wz = getPartWorldBox(ch)
                                        local isFlatWarn = (wy <= 6.0 and M.max(wx, wz) >= 16.0)
                                        if not (isActiveWarnColor and isWarnStyle and isFlatWarn) then
                                            BossEngine.staticArenaParts[ch] = true
                                        end
                                    end
                                end
                            end
                        elseif (ch:IsA("Model") or ch:IsA("Folder")) and ch ~= target.model and ch ~= Player.Character and not Players:GetPlayerFromCharacter(ch) then
                            local nl = ch.Name:lower()
                            if not hasKw(nl, PURE_SKIP_FOLDERS) then
                                snapThemePost(ch, depth + 1)
                            end
                        end
                    end
                end
                pcall(snapThemePost, workspace, 1)
            end
        end

        BossEngine.currentBossModel = target.model
        BossEngine.currentBossHum = target.hum
        BossEngine.currentTargetObj = target
        BossEngine.lastTrackedBossModel = target.model
        -- Tracked boss recorded
        if target.part and target.part.Parent then
            BossEngine.lastBossDeathPos = target.part.Position
        end

        local _, curHP, curMax, curPending = readBossHealth(target.model, target.bodyStats)
        if not curPending and not target.hpPending and BossEngine.prevEngagedModel == target.model and BossEngine.prevEngagedHP ~= nil then
            local delta = BossEngine.prevEngagedHP - curHP
            if delta > 0 and delta <= (curMax * 1.1) then
                BossEngine.damageDealt += delta
                local instDps = delta / M.max(dt, 0.016)
                BossEngine.liveDps += (instDps - BossEngine.liveDps) * M.clamp(dt * 4, 0.05, 0.35)
            end
        elseif curPending or target.hpPending then
            BossEngine.liveDps = 0
        end
        if not curPending then
            BossEngine.prevEngagedModel = target.model
            BossEngine.prevEngagedHP = curHP
        end
        target.hp = curHP
        target.maxHp = curMax
        target.hpPending = curPending

        expandBossHitboxForTarget(target)

        local bHead = target.head or target.part
        local bPos = bHead.Position
        local arenaFloorY, hipOff = getSafeFloorSurfaceY(target.model, bHead, target.part, root, hum, now)
        local minLegalY = arenaFloorY + hipOff + 2.8
        if not BossEngine.arenaCenter or BossEngine.prevEngagedModel ~= target.model then
            BossEngine.arenaCenter = Vector3.new(target.part.Position.X, arenaFloorY, target.part.Position.Z)
        end

        local aoeDetected, aoeRadius, hazardMeta = detectBossAOEOrUlt(target, now, arenaFloorY)

        if aoeDetected or now < BossEngine.evadeUntil or now < BossEngine.postAttackHoldUntil or now < (BossEngine.evadeMinUntil or 0) then
            local bossCenter = target.part.Position
            local rangeMult, sizeBonus = getBossScaleProfile(target)
            local bossBodyRad = M.clamp(((target.bodyStats and target.bodyStats.maxSpan or 22) * 0.5 + 24) * rangeMult, 38, 110)
            local dangerParts = BossEngine.activeDangerParts or {}
            local bossFwd = (target.part.CFrame.LookVector * Vector3.new(1, 0, 1))
            bossFwd = (bossFwd.Magnitude > 0.05) and bossFwd.Unit or Vector3.new(0, 0, -1)

            -- Measure true live maximum reach of every active red/pink cone, rectangle, or yellow circle!
            local maxLivePartRad = 0
            local hasYellowCircle = false
            for _, dp in ipairs(dangerParts) do
                if dp and dp.Parent and dp:IsA("BasePart") then
                    local wx, _, wz = getPartWorldBox(dp)
                    local halfExt = M.max(wx, wz) * 0.5
                    local offsetFromBoss = M.sqrt((dp.Position.X - bossCenter.X) ^ 2 + (dp.Position.Z - bossCenter.Z) ^ 2)
                    local reach = offsetFromBoss + halfExt
                    if reach > maxLivePartRad then maxLivePartRad = reach end
                    local col = extractPartVisualColor(dp)
                    if col then
                        local h, s = col:ToHSV()
                        if h > 0.08 and h <= 0.19 and s >= 0.40 then hasYellowCircle = true end
                    end
                end
            end

            local isUlt = hasYellowCircle or (hazardMeta and hazardMeta.isUltimate == true) or (BossEngine.chargeKind == "Ultimate") or (maxLivePartRad >= 42) or ((tonumber(aoeRadius) or 56) >= 60)
            local atkCF = BossEngine.lastAttackCF
            local atkRad = M.max(BossEngine.lastAttackRad or 0, ((isUlt and 68 or 54) * rangeMult) + sizeBonus * 0.5)

            -- Teleport strictly OUTSIDE the arena, scaling farther out for bigger/rarer bosses (Common -> Rare -> Epic -> Legendary -> Mythic -> Rainbow)!
            local arenaEdgeRad = BossEngine.arenaRadius or 108
            local outsideArenaMinDist = M.clamp(
                M.max(
                    arenaEdgeRad + 18 + (rangeMult - 1.0) * 44 + sizeBonus * 0.45,
                    M.max(maxLivePartRad + 34 * rangeMult, (isUlt and 128 or 116) * rangeMult + sizeBonus * 0.55)
                ),
                122,
                225
            )

            -- Hold cleanly at arena floor elevation outside the arena rim (BossEngine.maintainHold locks CFrame every frame!)
            local steadyFloorY = arenaFloorY + hipOff + 3.2

            local ac = BossEngine.arenaCenter or bossCenter
            local curArenaDist = M.sqrt((root.Position.X - ac.X) ^ 2 + (root.Position.Z - ac.Z) ^ 2)
            local curClear = evaluatePointHazardClearance(root.Position.X, root.Position.Z, bossCenter, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
            local needPick = (not BossEngine.evadingAOE) or (not BossEngine.lastSafeSpot) or (curArenaDist < (outsideArenaMinDist - 6))
            if not needPick then
                local spotArenaDist = M.sqrt((BossEngine.lastSafeSpot.X - ac.X) ^ 2 + (BossEngine.lastSafeSpot.Z - ac.Z) ^ 2)
                local spotClear = evaluatePointHazardClearance(BossEngine.lastSafeSpot.X, BossEngine.lastSafeSpot.Z, bossCenter, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
                if spotClear < 14 or spotArenaDist < (outsideArenaMinDist - 4) then needPick = true end
            end

            if needPick then
                if not BossEngine.evadingAOE then
                    BossEngine.evadeStartedAt = now
                    BossEngine.evadeMinUntil = now + 0.42
                end
                local candidates = {}
                local radii = {
                    outsideArenaMinDist,
                    outsideArenaMinDist + 16,
                    outsideArenaMinDist + 32,
                    outsideArenaMinDist + 50,
                }

                for _, rTry in ipairs(radii) do
                    for step = 0, 23 do
                        local ang = (step / 24) * (2 * M.pi)
                        local dx, dz = M.cos(ang), M.sin(ang)
                        -- Anchor ring around arena center so ALL 24 points sit cleanly OUTSIDE the circular arena perimeter!
                        local cx = ac.X + dx * rTry
                        local cz = ac.Z + dz * rTry
                        local clear = evaluatePointHazardClearance(cx, cz, bossCenter, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
                        local distFromArena = M.sqrt((cx - ac.X) ^ 2 + (cz - ac.Z) ^ 2)
                        local flatFromBoss = Vector3.new(cx - bossCenter.X, 0, cz - bossCenter.Z)
                        local behindDot = (flatFromBoss.Magnitude > 1) and flatFromBoss.Unit:Dot(-bossFwd) or 0

                        local score = M.min(clear, 60) * 120 + behindDot * 650
                        if clear >= 16 then
                            score += 28000
                        elseif clear >= 6 then
                            score += 16000
                        elseif clear >= 0 then
                            score += 6000
                        else
                            score -= 40000 + M.abs(clear) * 250
                        end
                        -- Strictly enforce staying OUTSIDE the arena perimeter!
                        if distFromArena >= outsideArenaMinDist then
                            score += 14000 - (distFromArena - outsideArenaMinDist) * 18
                        else
                            score -= (outsideArenaMinDist - distFromArena) * 450
                        end
                        candidates[#candidates + 1] = {x = cx, z = cz, r = rTry, score = score, clear = clear}
                    end
                end
                table.sort(candidates, function(a, b) return a.score > b.score end)

                local bestCand = candidates[1]
                local pickedPos = bestCand
                    and Vector3.new(bestCand.x, steadyFloorY, bestCand.z)
                    or Vector3.new(ac.X - bossFwd.X * outsideArenaMinDist, steadyFloorY, ac.Z - bossFwd.Z * outsideArenaMinDist)
                BossEngine.lastSafeSpot = pickedPos
                BossEngine.lastSafeDist = bestCand and bestCand.r or outsideArenaMinDist
            end

            BossEngine.evadingAOE = true
            BossEngine.tweenStartPos = nil
            BossEngine.lastHoverCF = nil

            local targetSafePos = Vector3.new(BossEngine.lastSafeSpot.X, BossEngine.lastSafeSpot.Y or steadyFloorY, BossEngine.lastSafeSpot.Z)
            -- Teleport IMMEDIATELY outside the arena whenever inside arena or near any hitbox!
            local nextPos
            if curClear < 14 or curArenaDist < (outsideArenaMinDist - 4) then
                nextPos = targetSafePos
            else
                local curXZDist = M.sqrt((targetSafePos.X - root.Position.X) ^ 2 + (targetSafePos.Z - root.Position.Z) ^ 2)
                if curXZDist <= 18 then
                    nextPos = targetSafePos
                else
                    local alpha = M.clamp((tonumber(dt) or 0.016) * 36, 0.65, 1)
                    nextPos = Vector3.new(
                        root.Position.X + (targetSafePos.X - root.Position.X) * alpha,
                        targetSafePos.Y,
                        root.Position.Z + (targetSafePos.Z - root.Position.Z) * alpha
                    )
                end
            end
            local safeCF = CFrame.new(nextPos, Vector3.new(bPos.X, nextPos.Y, bPos.Z))

            BossEngine.evadeHoldCF = safeCF
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = safeCF

            local cnt = isUlt and BossEngine.ultChargeCount or BossEngine.skillChargeCount
            local remStr = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" · %.1fs", BossEngine.chargeRemSec) or ""
            BossEngine.statusText = isUlt
                and M.fmtStr("Action: Evading Ultimate Outside Arena #%d (%d%%%s | %d studs)", cnt, BossEngine.chargePct, remStr, M.floor(BossEngine.lastSafeDist or outsideArenaMinDist))
                or M.fmtStr("Action: Evading Skill Outside Arena #%d (%d%%%s | %d studs)", cnt, BossEngine.chargePct, remStr, M.floor(BossEngine.lastSafeDist or outsideArenaMinDist))
            return
        end

        if BossEngine.evadingAOE then
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.reDodgeLockUntil = now + 0.35
        end
        BossEngine.lastSafeDist = 36

        -- RIGHT BEHIND THE BOSS'S BACK HEAD (at back-of-head level, safely behind frontal red skills & well inside expanded hitbox):
        local realHead = target.model:FindFirstChild("Head", true)
        local headPart = (realHead and realHead:IsA("BasePart") and realHead.Parent and (realHead.Position - target.part.Position).Magnitude <= 45)
            and realHead or bHead
        local headLook = (headPart and headPart.CFrame and (headPart.CFrame.LookVector * Vector3.new(1, 0, 1))) or Vector3.zero
        local rootLook = (target.part.CFrame.LookVector * Vector3.new(1, 0, 1))
        local lookFlat = (rootLook.Magnitude > 0.05) and rootLook or headLook
        local faceDir = (lookFlat.Magnitude > 0.05) and lookFlat.Unit or Vector3.new(0, 0, -1)

        local headPos, headHalfH, headDepth
        if headPart and headPart ~= target.part and headPart.Name:lower():find("head", 1, true) then
            headPos = headPart.Position
            headDepth = M.max(headPart.Size.X, headPart.Size.Z) * 0.5
            headHalfH = (headPart.Size and headPart.Size.Y or 2) * 0.5
        else
            local topOff = BossEngine.cachedTopOffset[target.model]
            if not topOff then
                topOff = (target.bodyStats and target.bodyStats.valid)
                    and M.max(4.0, (target.bodyStats.maxY - target.part.Position.Y) * 0.82)
                    or 8.0
                BossEngine.cachedTopOffset[target.model] = topOff
            end
            headPos = target.part.Position + Vector3.new(0, topOff, 0)
            headHalfH = 2.0
            headDepth = 2.5
        end

        -- Position behind the back of the boss's head; on Mythic bosses (especially in Auto All Bosses),
        -- step much farther back and higher above the head so frontal red skills cannot reach!
        local bodySpan = (target.bodyStats and target.bodyStats.maxSpan) or 18
        local tierLow = (target.tierWord or ""):lower()
        local isMythicTgt = (tierLow == "mythic" or (target.searchTag and target.searchTag:find("mythic", 1, true) ~= nil))
        local behindHeadOff = isMythicTgt
            and M.clamp(headDepth + bodySpan * 0.52 + 12.0, 21.0, 34.0)
            or  M.clamp(headDepth + bodySpan * 0.28 + 5.0, 10.5, 18.0)
        local backHeadPos = Vector3.new(headPos.X - faceDir.X * behindHeadOff, headPos.Y, headPos.Z - faceDir.Z * behindHeadOff)

        local extraLift = isMythicTgt and M.clamp(headHalfH * 2.4 + 13.5, 14.0, 24.0) or (headHalfH * 0.35 + 1.0)
        local rawHoverY = M.max(headPos.Y + extraLift, minLegalY)
        if not BossEngine.smoothHoverY or M.abs(rawHoverY - BossEngine.smoothHoverY) > 26 then
            BossEngine.smoothHoverY = rawHoverY
        else
            BossEngine.smoothHoverY += (rawHoverY - BossEngine.smoothHoverY) * M.clamp((tonumber(dt) or 0.016) * 10, 0.10, 0.30)
        end
        local hoverPos = Vector3.new(backHeadPos.X, BossEngine.smoothHoverY, backHeadPos.Z)
        local hoverCF = CFrame.new(hoverPos, Vector3.new(headPos.X, hoverPos.Y, headPos.Z))

        -- INSTANT TELEPORT on initial turn-on / new boss engage so skills do NOT trigger on approach;
        -- AFTER landing behind the boss's back head, smoothly TWEEN directly behind its back head (both on post-dodge return & live boss movement/rotation)!
        local distToHead = (hoverPos - root.Position).Magnitude
        local nextCF = hoverCF
        if not BossEngine.hasLandedOnHead then
            BossEngine.tweenStartPos = nil
            if distToHead > 360 then
                BossEngine.arenaFloorY = nil
                BossEngine.lastFloorRayT = -100
                BossEngine.streamSettleUntil = M.max(BossEngine.streamSettleUntil or 0, now + 0.65)
                BossEngine.pendingPostSettleSnap = true
                task.spawn(function()
                    pcall(function()
                        if Player.RequestStreamAroundAsync then
                            Player:RequestStreamAroundAsync(hoverPos)
                        end
                    end)
                end)
            else
                BossEngine.hasLandedOnHead = true
            end
            nextCF = hoverCF
        elseif distToHead > 360 then
            BossEngine.tweenStartPos = nil
            BossEngine.arenaFloorY = nil
            BossEngine.lastFloorRayT = -100
            BossEngine.streamSettleUntil = M.max(BossEngine.streamSettleUntil or 0, now + 0.65)
            BossEngine.pendingPostSettleSnap = true
            task.spawn(function()
                pcall(function()
                    if Player.RequestStreamAroundAsync then
                        Player:RequestStreamAroundAsync(hoverPos)
                    end
                end)
            end)
            nextCF = hoverCF
        elseif distToHead > 8 then
            if not BossEngine.tweenStartPos or BossEngine.tweenTargetModel ~= target.model or (now - BossEngine.tweenStartT) > (BossEngine.tweenDur + 0.14) then
                BossEngine.tweenStartPos = root.Position
                BossEngine.tweenStartT = now
                BossEngine.tweenElapsed = 0
                BossEngine.tweenTargetModel = target.model
                BossEngine.tweenDur = M.clamp(distToHead / 280, 0.16, 0.48)
            end
            BossEngine.tweenElapsed = (BossEngine.tweenElapsed or 0) + M.max(dt or 0.016, 0)
            local rawA = M.max(now - BossEngine.tweenStartT, BossEngine.tweenElapsed) / M.max(BossEngine.tweenDur, 0.001)
            if rawA >= 1 then
                BossEngine.tweenStartPos = nil
                nextCF = hoverCF
            else
                local a = M.clamp(rawA, 0, 1)
                -- Smooth cubic ease-out directly to behind the back of the boss's head (gentle low lift, no sky-launch!)
                local inv = 1 - a
                local ease = 1 - inv * inv * inv
                local gentleLift = M.sin(M.pi * a) * M.clamp(distToHead * 0.035, 1.0, 4.0)
                local sx = BossEngine.tweenStartPos.X + (hoverPos.X - BossEngine.tweenStartPos.X) * ease
                local sz = BossEngine.tweenStartPos.Z + (hoverPos.Z - BossEngine.tweenStartPos.Z) * ease
                local sy = BossEngine.tweenStartPos.Y + (hoverPos.Y - BossEngine.tweenStartPos.Y) * ease + gentleLift
                local stepPos = Vector3.new(sx, M.max(sy, minLegalY), sz)
                if (hoverPos - stepPos).Magnitude <= 3.5 then
                    BossEngine.tweenStartPos = nil
                    nextCF = hoverCF
                else
                    nextCF = CFrame.new(stepPos, Vector3.new(headPos.X, stepPos.Y, headPos.Z))
                end
            end
        else
            BossEngine.tweenStartPos = nil
            -- Smooth micro-tween behind the boss's back head while it walks or turns
            local followAlpha = M.clamp((tonumber(dt) or 0.016) * 16, 0.18, 0.65)
            local curPos = root.Position
            local smPos = Vector3.new(
                curPos.X + (hoverPos.X - curPos.X) * followAlpha,
                M.max(curPos.Y + (hoverPos.Y - curPos.Y) * followAlpha, minLegalY),
                curPos.Z + (hoverPos.Z - curPos.Z) * followAlpha
            )
            nextCF = CFrame.new(smPos, Vector3.new(headPos.X, smPos.Y, headPos.Z))
        end

        if nextCF.Position.Y < minLegalY then
            nextCF = CFrame.new(nextCF.Position.X, minLegalY, nextCF.Position.Z) * (nextCF - nextCF.Position)
        end
        BossEngine.lastSafeSpot = nextCF.Position
        BossEngine.lastHoverCF = nextCF

        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.CFrame = nextCF

        if BossEngine.isCharging then
            local cKind = BossEngine.chargeKind or "Skill"
            local cNum = (cKind == "Ultimate") and BossEngine.ultChargeCount or BossEngine.skillChargeCount
            local remStr = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" · %.1fs", BossEngine.chargeRemSec) or ""
            BossEngine.statusText = M.fmtStr("Action: Boss Charging %s #%d (%d%%%s) | Punching...", cKind, cNum, BossEngine.chargePct, remStr)
        else
            BossEngine.statusText = curPending
                and M.fmtStr("Action: Engaging %s | Syncing HP...", target.name)
                or M.fmtStr("Action: Killing %s | HP: %s / %s", target.name, Core.fmtCompact(curHP), Core.fmtCompact(curMax))
        end
    end

    local lastPassivePoll = -100
    function BossEngine.markPassiveDirty()
        lastPassivePoll = -100
    end
    function BossEngine.pollPassiveStatus()
        local now = M.clock()
        if (now - lastPassivePoll) < 3.0 then return end
        lastPassivePoll = now
        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if root then Combat.refreshTargets(root.Position, false) end
    end
end

----------------------------------------------------------------
-- Character Freeze Helper (Used by Punch Tab)
----------------------------------------------------------------
local CharPhysics = {
    freezeEnabled = false, freezeCF = nil, freezeAnchoredBackup = nil,
    freezeSpeedBackup = nil, freezeJumpPowBackup = nil, freezeJumpHtBackup = nil, freezeChar = nil,
}

do
    function CharPhysics.applyFreeze(on)
        local want = (on == true) and Config.Active
        CharPhysics.freezeEnabled = want
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if want then
            if root then
                if CharPhysics.freezeChar ~= char or CharPhysics.freezeAnchoredBackup == nil then
                    CharPhysics.freezeAnchoredBackup = root.Anchored
                    CharPhysics.freezeChar = char
                end
                CharPhysics.freezeCF = root.CFrame
                pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
                pcall(function() root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end)
                pcall(function() root.Anchored = true end)
            end
            if hum then
                if CharPhysics.freezeSpeedBackup == nil then
                    local okS, ws = pcall(function() return hum.WalkSpeed end)
                    CharPhysics.freezeSpeedBackup = okS and ws or OriginalState.WalkSpeed
                    local okP, jp = pcall(function() return hum.JumpPower end)
                    if okP and type(jp) == "number" then CharPhysics.freezeJumpPowBackup = jp end
                    local okH, jh = pcall(function() return hum.JumpHeight end)
                    if okH and type(jh) == "number" then CharPhysics.freezeJumpHtBackup = jh end
                end
                pcall(function() hum.WalkSpeed = 0 end)
                pcall(function() hum.JumpPower = 0 end)
                pcall(function() hum.JumpHeight = 0 end)
            end
        else
            if root then
                local restoreAnc = (CharPhysics.freezeAnchoredBackup == true)
                pcall(function() root.Anchored = restoreAnc end)
                pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
                pcall(function() root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end)
            end
            if hum then
                pcall(function() hum.WalkSpeed = CharPhysics.freezeSpeedBackup or OriginalState.WalkSpeed end)
                if CharPhysics.freezeJumpPowBackup ~= nil then
                    pcall(function() hum.JumpPower = CharPhysics.freezeJumpPowBackup end)
                end
                if CharPhysics.freezeJumpHtBackup ~= nil then
                    pcall(function() hum.JumpHeight = CharPhysics.freezeJumpHtBackup end)
                end
            end
            CharPhysics.freezeCF = nil
            CharPhysics.freezeAnchoredBackup = nil
            CharPhysics.freezeSpeedBackup = nil
            CharPhysics.freezeJumpPowBackup = nil
            CharPhysics.freezeJumpHtBackup = nil
            CharPhysics.freezeChar = nil
        end
    end

    function CharPhysics.stepFreeze()
        if not (Config.Active and CharPhysics.freezeEnabled) then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (char and root) then return end
        if CharPhysics.freezeChar ~= char or not CharPhysics.freezeCF then
            CharPhysics.applyFreeze(true)
            return
        end
        if not root.Anchored then
            pcall(function() root.Anchored = true end)
        end
        if (root.Position - CharPhysics.freezeCF.Position).Magnitude > 0.05 then
            root.CFrame = CharPhysics.freezeCF
            pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
            pcall(function() root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end)
        end
        if hum and hum.WalkSpeed ~= 0 then
            pcall(function() hum.WalkSpeed = 0 end)
        end
    end
end

----------------------------------------------------------------
-- Chat-Aware Hide Name (Used by Settings Tab)
----------------------------------------------------------------
local Visuals = {}
do
    local SpoofedNameLabels = {}
    local GuardedWrite = setmetatable({}, {__mode = "k"})

    local function isOwnOrClan(inst)
        if (Runtime.UI.GUI and inst:IsDescendantOf(Runtime.UI.GUI)) or (Runtime.UI.ToggleGui and inst:IsDescendantOf(Runtime.UI.ToggleGui)) then return true end
        local ancSg = inst:FindFirstAncestorOfClass("ScreenGui")
        if ancSg and (ancSg.Name:sub(1, 3) == "AX_" or ancSg.Name:sub(1, 4) == "AXF_" or ancSg:GetAttribute("YuiHubInstance") ~= nil) then return true end
        local cur = inst
        for _ = 1, 5 do
            if not cur then break end
            local nl = cur.Name:lower()
            if nl:find("clan") or nl:find("guild") or nl:find("crew") or nl:find("gang") or nl:find("club") or nl:find("faction") then return true end
            cur = cur.Parent
        end
        return false
    end

    local function writeGuarded(lbl, txt)
        if not (lbl and lbl.Parent) or lbl.Text == txt then return end
        GuardedWrite[lbl] = true; lbl.Text = txt; GuardedWrite[lbl] = nil
    end

    function Visuals.replaceNameOnly(txt, alias)
        if not txt or txt == "" then return nil end
        local uName, dName = Player.Name, Player.DisplayName
        local updated, changed = txt, false
        if dName and dName ~= "" and dName ~= uName and updated:find(dName, 1, true) then
            updated = updated:gsub(dName:gsub("(%W)", "%%%1"), alias); changed = true
        end
        if uName and uName ~= "" and updated:find(uName, 1, true) then
            updated = updated:gsub(uName:gsub("(%W)", "%%%1"), alias); changed = true
        end
        local otherAlias = (alias == "ANONYMOUS") and "アノニマス" or "ANONYMOUS"
        if updated:find(otherAlias, 1, true) then
            updated = updated:gsub(otherAlias:gsub("(%W)", "%%%1"), alias); changed = true
        end
        return changed and updated or nil
    end

    function Visuals.bindHideName(lbl)
        if not Config.HideNameEnabled or not (lbl and lbl:IsA("TextLabel")) or isOwnOrClan(lbl) then return end
        local curTxt = lbl.Text or ""
        if curTxt:match("^%s*%[.-%]%s*$") then return end
        local alias = Config.HideNameAlias or "ANONYMOUS"
        local entry = SpoofedNameLabels[lbl]
        if not entry then
            local patched = Visuals.replaceNameOnly(curTxt, alias)
            if not patched then return end
            entry = {origText = curTxt, conn = nil}
            SpoofedNameLabels[lbl] = entry
            writeGuarded(lbl, patched)
            entry.conn = lbl:GetPropertyChangedSignal("Text"):Connect(function()
                if GuardedWrite[lbl] or not Config.HideNameEnabled then return end
                local latest = lbl.Text or ""
                entry.origText = latest
                local rep = Visuals.replaceNameOnly(latest, Config.HideNameAlias or "ANONYMOUS")
                if rep then writeGuarded(lbl, rep) end
            end)
        else
            local patched = Visuals.replaceNameOnly(entry.origText, alias)
            if patched then writeGuarded(lbl, patched) end
        end
    end

    function Visuals.refreshHideNames()
        if not Config.HideNameEnabled then return end
        for lbl, entry in pairs(SpoofedNameLabels) do
            if lbl and lbl.Parent then
                local patched = Visuals.replaceNameOnly(entry.origText, Config.HideNameAlias or "ANONYMOUS")
                if patched then writeGuarded(lbl, patched) end
            else
                if entry.conn then pcall(function() entry.conn:Disconnect() end) end
                SpoofedNameLabels[lbl] = nil
            end
        end
        for _, root in ipairs({Player:FindFirstChildOfClass("PlayerGui"), Player.Character}) do
            if root then for _, d in ipairs(root:GetDescendants()) do if d:IsA("TextLabel") then Visuals.bindHideName(d) end end end
        end
        pcall(function()
            local cg = SafeService("CoreGui")
            for _, sub in ipairs({"PlayerList", "ExperienceChat"}) do
                local f = cg and cg:FindFirstChild(sub)
                if f then for _, d in ipairs(f:GetDescendants()) do if d:IsA("TextLabel") then Visuals.bindHideName(d) end end end
            end
        end)
    end

    function Visuals.restoreHiddenNames()
        for lbl, entry in pairs(SpoofedNameLabels) do
            if entry.conn then pcall(function() entry.conn:Disconnect() end) end
            pcall(function() if lbl and lbl.Parent then writeGuarded(lbl, entry.origText) end end)
            SpoofedNameLabels[lbl] = nil
        end
    end
end

----------------------------------------------------------------
-- Fast-Rep Zero-Lag Stat Popup Shield (Strength / Durability-Endurance / Agility)
-- 4-Layer Source-Stop Engine:
--   1. Native "Show Popups" / "Mostrar ventanas emergentes" auto-disable
--   2. Safe OnClientEvent mute for popup-only remotes (getconnections)
--   3. Popup ScreenGui & nested container suppression + LocalScript pause + burst detection
--   4. Zero-allocation ring-queue deferred destroy (1.4ms/frame cap) + sound guard
----------------------------------------------------------------
do
    local DESTROY_BUDGET_SEC = 0.0014
    local MAX_DESTROY_QUEUE  = 2048
    local BURST_WINDOW_SEC   = 0.40
    local BURST_THRESHOLD    = 4

    local PROTECTED_GUI_KW = {
        "chat", "touchgui", "boss", "shop", "store", "quest", "wheel", "spin", "fortune",
        "inventory", "trade", "clans", "mastery", "benefits", "packs", "codes", "settings",
        "rebirth", "daily", "login", "streak", "calendar", "playtime", "reward", "gift",
        "topbar", "backpack", "playerlist", "freecam",
    }
    -- UNVERIFIED HEURISTICS: common Muscle Legends / ML-copy names isolated here.
    -- Dynamic burst detection catches custom-named copies automatically.
    local POPUP_GUI_EXACT = {
        stateffectsgui = true, stateffects = true, statpopupgui = true, statpopupsgui = true,
        popupgui = true, popupsgui = true, floatingstatsgui = true, statgainpopupgui = true,
        effectsgui = true,
    }
    local POPUP_GUI_KW = {"stateffect", "statuseffect", "statpopup", "popup", "gainpopup", "floatingstat", "effect", "gain", "float"}
    local STAT_POPUP_KW = {
        "strength", "fuerza", "str",
        "durability", "durabilidad", "endurance", "resistencia", "dura",
        "agility", "agilidad", "speed", "velocidad", "agi",
        "stateffect", "statpopup", "popup", "gain", "float",
    }
    local POPUP_TEMPLATE_NAMES = {
        strengthframe = true, durabilityframe = true, enduranceframe = true,
        agilityframe = true, speedframe = true, strengthpopup = true,
        durabilitypopup = true, endurancepopup = true, agilitypopup = true,
        stateffect = true, statpopup = true, gainpopup = true,
    }
    local POPUP_REMOTE_ALLOW = {
        "stateffect", "stat_effect", "statpopup", "stat_popup", "popup",
        "gainpopup", "floatingtext", "showpopup", "showeffect",
    }
    local POPUP_REMOTE_BLOCK = {
        "muscle", "rep", "lift", "workout", "train", "rebirth", "prestige",
        "punch", "combat", "boss", "quest", "gift", "daily", "chest",
        "wheel", "spin", "shop", "pet", "egg", "trade", "data", "save", "setting",
    }
    local NATIVE_TOGGLE_LABELS = {
        "show popups", "stat popups", "stat effects", "popups",
        "mostrar ventanas emergentes", "ventanas emergentes",
    }
    local NATIVE_BOOL_NAMES = {
        showpopups = true, popups = true, showstateffects = true,
        stateffects = true, ventanasemergentes = true,
    }

    local PS = {
        active = false,
        conns = {},
        watchedGuis = setmetatable({}, {__mode = "k"}),
        suppressedHosts = setmetatable({}, {__mode = "k"}),
        suppressedContainers = setmetatable({}, {__mode = "k"}),
        burstByContainer = setmetatable({}, {__mode = "k"}),
        disabledGuis = {},
        disabledContainers = {},
        disabledScripts = {},
        hiddenTemplates = {},
        mutedConns = {},
        origBools = {},
        origAttrs = {},
        flippedNativeBtn = nil,
        nativeSynced = false,
        lastNativeSync = -100,
        lastSoundAllowT = 0,
        q = {},
        qHead = 1,
        qTail = 0,
        summary = "Idle",
    }

    local function cleanGuiStr(txt)
        return tostring(txt or ""):gsub("<[^>]+>", ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    end

    local function hasAnySub(strLow, list)
        if not strLow or strLow == "" then return false end
        for i = 1, #list do
            if strLow:find(list[i], 1, true) then return true end
        end
        return false
    end

    local function isOwnHubObj(inst)
        if not inst then return false end
        if Runtime.UI.GUI and (inst == Runtime.UI.GUI or inst:IsDescendantOf(Runtime.UI.GUI)) then return true end
        if Runtime.UI.ToggleGui and (inst == Runtime.UI.ToggleGui or inst:IsDescendantOf(Runtime.UI.ToggleGui)) then return true end
        if Runtime.SoundContainer and (inst == Runtime.SoundContainer or inst:IsDescendantOf(Runtime.SoundContainer)) then return true end
        local sg = inst:IsA("ScreenGui") and inst or inst:FindFirstAncestorOfClass("ScreenGui")
        if sg and (sg.Name:sub(1, 3) == "AX_" or sg.Name:sub(1, 4) == "AXF_" or sg:GetAttribute("YuiHubInstance") ~= nil) then return true end
        return false
    end

    local function isProtectedGuiName(nameStr)
        local nl = tostring(nameStr or ""):lower()
        if nl == "" or POPUP_GUI_EXACT[nl] then return false end
        return hasAnySub(nl, PROTECTED_GUI_KW)
    end

    local function hasProtectedGuiAncestor(d, sg)
        if sg and isProtectedGuiName(sg.Name) then return true end
        local cur = d
        for _ = 1, 16 do
            if not cur or cur == game or cur:IsA("PlayerGui") then break end
            if isProtectedGuiName(cur.Name) then return true end
            if cur == sg then break end
            cur = cur.Parent
        end
        return false
    end

    local function hasProtectedGuiDescendant(inst)
        if isProtectedGuiName(inst.Name) then return true end
        for _, sub in ipairs(inst:GetDescendants()) do
            if isProtectedGuiName(sub.Name) then return true end
        end
        return false
    end

    local function queuePopupDestroy(inst)
        if not (inst and inst.Parent) then return end
        local size = PS.qTail - PS.qHead + 1
        if size >= MAX_DESTROY_QUEUE then
            local old = PS.q[PS.qHead]
            PS.q[PS.qHead] = nil
            PS.qHead += 1
            if old and old.Parent then pcall(old.Destroy, old) end
        end
        PS.qTail += 1
        PS.q[PS.qTail] = inst
    end

    local function looksLikeStatPopup(inst)
        if not (inst and inst:IsA("GuiObject")) then return false end
        local nl = tostring(inst.Name or ""):lower()
        if POPUP_TEMPLATE_NAMES[nl] or hasAnySub(nl, STAT_POPUP_KW) then
            return true
        end
        if inst:IsA("TextLabel") or inst:IsA("TextButton") then
            local okT, rawT = pcall(function() return inst.Text end)
            if okT and type(rawT) == "string" and #rawT > 0 and #rawT <= 56 then
                local tl = cleanGuiStr(rawT)
                if tl:match("^%+%s*[%d%.,]") or hasAnySub(tl, STAT_POPUP_KW) then
                    return true
                end
            end
        end
        for _, ch in ipairs(inst:GetChildren()) do
            if ch:IsA("TextLabel") or ch:IsA("TextButton") then
                local okT, rawT = pcall(function() return ch.Text end)
                if okT and type(rawT) == "string" and #rawT > 0 and #rawT <= 56 then
                    local tl = cleanGuiStr(rawT)
                    if tl:match("^%+%s*[%d%.,]") or hasAnySub(tl, STAT_POPUP_KW) then
                        return true
                    end
                end
            elseif ch:IsA("ImageLabel") then
                local cl = tostring(ch.Name or ""):lower()
                if hasAnySub(cl, STAT_POPUP_KW) then
                    return true
                end
            end
        end
        return false
    end

    local function suppressPopupScreenGui(sg)
        if not (sg and sg.Parent and sg:IsA("ScreenGui")) then return end
        if isOwnHubObj(sg) or isProtectedGuiName(sg.Name) then return end

        if PS.disabledGuis[sg] == nil then
            PS.disabledGuis[sg] = sg.Enabled
        end
        if sg.Enabled then
            pcall(function() sg.Enabled = false end)
        end

        -- Pause LocalScripts housed inside this popup ScreenGui to stop :Clone() & TweenService at the source
        for _, desc in ipairs(sg:GetDescendants()) do
            if desc:IsA("LocalScript") and PS.disabledScripts[desc] == nil then
                PS.disabledScripts[desc] = desc.Disabled
                pcall(function() desc.Disabled = true end)
            end
        end

        if not PS.suppressedHosts[sg] then
            PS.suppressedHosts[sg] = true
            PS.summary = "ScreenGui: " .. sg.Name

            for _, ch in ipairs(sg:GetChildren()) do
                if ch:IsA("GuiObject") and not hasProtectedGuiDescendant(ch) then
                    pcall(function() ch.Visible = false end)
                    if looksLikeStatPopup(ch) then
                        queuePopupDestroy(ch)
                    end
                end
            end

            -- Zero-closure-per-popup sink on top-level ScreenGui children
            PS.conns[#PS.conns + 1] = sg.ChildAdded:Connect(function(ch)
                if not PS.active then return end
                if ch:IsA("GuiObject") then
                    pcall(function() ch.Visible = false end)
                    queuePopupDestroy(ch)
                elseif ch:IsA("Sound") then
                    pcall(function() ch.Volume = 0; if ch.IsPlaying then ch:Stop() end end)
                    queuePopupDestroy(ch)
                end
            end)

            PS.conns[#PS.conns + 1] = sg:GetPropertyChangedSignal("Enabled"):Connect(function()
                if PS.active and sg.Enabled then
                    pcall(function() sg.Enabled = false end)
                end
            end)
        end
    end

    -- Fallback when a game places Strength/Durability/Agility popups inside a Frame/Folder of a shared main HUD ScreenGui
    local function suppressPopupContainer(container)
        if not (container and container.Parent) then return end
        if isOwnHubObj(container) or PS.suppressedContainers[container] then return end
        if isProtectedGuiName(container.Name) or hasProtectedGuiDescendant(container) then return end

        PS.suppressedContainers[container] = true
        PS.summary = "Container: " .. container.Name
        if container:IsA("GuiObject") then
            if PS.disabledContainers[container] == nil then
                PS.disabledContainers[container] = container.Visible
            end
            if container.Visible then
                pcall(function() container.Visible = false end)
            end
            PS.conns[#PS.conns + 1] = container:GetPropertyChangedSignal("Visible"):Connect(function()
                if PS.active and container.Visible then
                    pcall(function() container.Visible = false end)
                end
            end)
        end
        for _, ch in ipairs(container:GetChildren()) do
            if ch:IsA("GuiObject") and looksLikeStatPopup(ch) then
                pcall(function() ch.Visible = false end)
                queuePopupDestroy(ch)
            end
        end
        PS.conns[#PS.conns + 1] = container.ChildAdded:Connect(function(ch)
            if not PS.active then return end
            if ch:IsA("GuiObject") then
                pcall(function() ch.Visible = false end)
                queuePopupDestroy(ch)
            end
        end)
    end

    local function recordBurstAndPromote(container, sg)
        if not container then return end
        if sg and PS.suppressedHosts[sg] then return end
        if PS.suppressedContainers[container] then return end

        local now = M.clock()
        local tr = PS.burstByContainer[container]
        if not tr or (now - tr.t0) > BURST_WINDOW_SEC then
            PS.burstByContainer[container] = {t0 = now, count = 1}
        else
            tr.count += 1
            if tr.count >= BURST_THRESHOLD then
                PS.burstByContainer[container] = nil
                if container:IsA("ScreenGui") then
                    suppressPopupScreenGui(container)
                elseif sg and container == sg then
                    suppressPopupScreenGui(sg)
                else
                    suppressPopupContainer(container)
                end
            end
        end
    end

    local function watchScreenGuiForPopups(sg)
        if not (sg and sg.Parent and sg:IsA("ScreenGui")) then return end
        if isOwnHubObj(sg) or isProtectedGuiName(sg.Name) or PS.watchedGuis[sg] then return end
        PS.watchedGuis[sg] = true

        local gl = tostring(sg.Name or ""):lower()
        if POPUP_GUI_EXACT[gl] or hasAnySub(gl, POPUP_GUI_KW) then
            suppressPopupScreenGui(sg)
            return
        end

        PS.conns[#PS.conns + 1] = sg.ChildAdded:Connect(function(ch)
            if not PS.active or PS.suppressedHosts[sg] then return end
            if ch:IsA("GuiObject") and looksLikeStatPopup(ch) then
                pcall(function() ch.Visible = false end)
                queuePopupDestroy(ch)
                recordBurstAndPromote(sg, sg)
            end
        end)
    end

    -- Layer 1: Flip native in-game "Show Popups" / "Mostrar ventanas emergentes" setting OFF
    local function syncNativePopupSettingOff()
        local now = M.clock()
        if PS.nativeSynced and (now - PS.lastNativeSync) < 10.0 then return end
        PS.lastNativeSync = now

        local roots = {Player}
        for _, fn in ipairs({"Settings", "settings", "Data", "PlayerData", "Config", "Values"}) do
            local f = Player:FindFirstChild(fn)
            if f then roots[#roots + 1] = f end
        end
        for _, root in ipairs(roots) do
            for _, ch in ipairs(root:GetChildren()) do
                if ch:IsA("BoolValue") and NATIVE_BOOL_NAMES[ch.Name:lower()] and ch.Value == true then
                    if PS.origBools[ch] == nil then PS.origBools[ch] = ch.Value end
                    pcall(function() ch.Value = false end)
                    PS.nativeSynced = true
                end
            end
            for ak, av in pairs(root:GetAttributes()) do
                if av == true and NATIVE_BOOL_NAMES[tostring(ak):lower()] then
                    local keyId = tostring(root) .. "::" .. tostring(ak)
                    if PS.origAttrs[keyId] == nil then
                        PS.origAttrs[keyId] = {inst = root, key = ak, val = av}
                    end
                    pcall(function() root:SetAttribute(ak, false) end)
                    PS.nativeSynced = true
                end
            end
        end

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return end
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and not isOwnHubObj(gui) then
                local gn = gui.Name:lower()
                if gn ~= "chat" and gn ~= "bubblechat" and gn ~= "touchgui" and gn ~= "freecam" then
                    for _, desc in ipairs(gui:GetDescendants()) do
                        if desc:IsA("TextLabel") and desc.Text and #desc.Text > 0 and #desc.Text <= 52 then
                            local tl = cleanGuiStr(desc.Text)
                            if hasAnySub(tl, NATIVE_TOGGLE_LABELS) then
                                local row = desc.Parent
                                if row then
                                    for _, sib in ipairs(row:GetDescendants()) do
                                        if sib:IsA("GuiButton") then
                                            local bt = sib:IsA("TextButton") and cleanGuiStr(sib.Text) or ""
                                            if bt == "" then
                                                local subLbl = sib:FindFirstChildWhichIsA("TextLabel")
                                                if subLbl then bt = cleanGuiStr(subLbl.Text) end
                                            end
                                            if bt == "on" or bt == "en" or bt == "yes" or bt == "si" or bt == "sí" or bt == "enabled" then
                                                if Core.fireGuiButton(sib) then
                                                    PS.flippedNativeBtn = sib
                                                    PS.nativeSynced = true
                                                    PS.summary = "Native Setting OFF"
                                                    return
                                                end
                                            elseif bt == "off" or bt == "no" or bt == "disabled" then
                                                PS.nativeSynced = true
                                                return
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- Layer 2: Mute popup-only RemoteEvent OnClientEvent connections (zero callback cost per rep)
    local function mutePopupRemoteListeners()
        if type(getconnections) ~= "function" then return end
        local function scanContainer(root)
            if not root then return end
            for _, inst in ipairs(root:GetDescendants()) do
                if inst:IsA("RemoteEvent") then
                    local nl = inst.Name:lower()
                    if hasAnySub(nl, POPUP_REMOTE_ALLOW) and not hasAnySub(nl, POPUP_REMOTE_BLOCK) then
                        local ok, conns = pcall(getconnections, inst.OnClientEvent)
                        if ok and type(conns) == "table" then
                            for _, conn in ipairs(conns) do
                                if conn and type(conn.Disable) == "function" then
                                    local dup = false
                                    for i = 1, #PS.mutedConns do
                                        if PS.mutedConns[i] == conn then dup = true; break end
                                    end
                                    if not dup and pcall(conn.Disable, conn) then
                                        PS.mutedConns[#PS.mutedConns + 1] = conn
                                        PS.summary = "Muted Remote: " .. inst.Name
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        scanContainer(ReplicatedStorage)
        scanContainer(Player)
    end

    local function hidePopupTemplates()
        for _, inst in ipairs(ReplicatedStorage:GetDescendants()) do
            if inst:IsA("GuiObject") and POPUP_TEMPLATE_NAMES[inst.Name:lower()] then
                if PS.hiddenTemplates[inst] == nil then
                    PS.hiddenTemplates[inst] = inst.Visible
                end
                if inst.Visible then
                    pcall(function() inst.Visible = false end)
                end
            end
        end
    end

    local function disconnectShieldConns()
        for i = #PS.conns, 1, -1 do
            pcall(function() PS.conns[i]:Disconnect() end)
            PS.conns[i] = nil
        end
        PS.watchedGuis = setmetatable({}, {__mode = "k"})
        PS.suppressedHosts = setmetatable({}, {__mode = "k"})
        PS.suppressedContainers = setmetatable({}, {__mode = "k"})
        PS.burstByContainer = setmetatable({}, {__mode = "k"})
    end

    local function restoreShieldState()
        for i = #PS.mutedConns, 1, -1 do
            local conn = PS.mutedConns[i]
            PS.mutedConns[i] = nil
            if conn and type(conn.Enable) == "function" then
                pcall(conn.Enable, conn)
            end
        end
        for scr, origDis in pairs(PS.disabledScripts) do
            PS.disabledScripts[scr] = nil
            if scr and scr.Parent then pcall(function() scr.Disabled = origDis end) end
        end
        for sg, origEn in pairs(PS.disabledGuis) do
            PS.disabledGuis[sg] = nil
            if sg and sg.Parent then pcall(function() sg.Enabled = origEn end) end
        end
        for cont, origVis in pairs(PS.disabledContainers) do
            PS.disabledContainers[cont] = nil
            if cont and cont.Parent then pcall(function() cont.Visible = origVis end) end
        end
        for tpl, origVis in pairs(PS.hiddenTemplates) do
            PS.hiddenTemplates[tpl] = nil
            if tpl and tpl.Parent then pcall(function() tpl.Visible = origVis end) end
        end
        for bv, origVal in pairs(PS.origBools) do
            PS.origBools[bv] = nil
            if bv and bv.Parent then pcall(function() bv.Value = origVal end) end
        end
        for k, rec in pairs(PS.origAttrs) do
            PS.origAttrs[k] = nil
            if rec and rec.inst and rec.inst.Parent then pcall(function() rec.inst:SetAttribute(rec.key, rec.val) end) end
        end
        if PS.flippedNativeBtn and PS.flippedNativeBtn.Parent then
            local btn = PS.flippedNativeBtn
            local bt = btn:IsA("TextButton") and cleanGuiStr(btn.Text) or ""
            if bt == "" then
                local subLbl = btn:FindFirstChildWhichIsA("TextLabel")
                if subLbl then bt = cleanGuiStr(subLbl.Text) end
            end
            if bt == "off" or bt == "no" or bt == "disabled" then
                pcall(Core.fireGuiButton, btn)
            end
        end
        PS.flippedNativeBtn = nil
        PS.nativeSynced = false
        PS.q = {}; PS.qHead = 1; PS.qTail = 0
        PS.summary = "Idle"
    end

    function Perf.isSuppressedPopupHost(sg)
        return sg ~= nil and PS.suppressedHosts[sg] == true
    end

    function Perf.drainRepPopupQueue()
        local head, tail = PS.qHead, PS.qTail
        if head > tail then return end
        local t0 = M.clock()
        while head <= tail do
            local obj = PS.q[head]
            PS.q[head] = nil
            head += 1
            if obj and obj.Parent then
                pcall(obj.Destroy, obj)
            end
            if (head % 12 == 0) and (M.clock() - t0 >= DESTROY_BUDGET_SEC) then
                break
            end
        end
        if head > tail then
            PS.qHead = 1; PS.qTail = 0
        else
            PS.qHead = head
        end
    end

    function Perf.setRepPopupShield(on)
        local want = (on == true) and Config.Active
        if want then
            if PS.active then return end
            PS.active = true
            disconnectShieldConns()

            local pGui = Player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                for _, child in ipairs(pGui:GetChildren()) do
                    if child:IsA("ScreenGui") then
                        watchScreenGuiForPopups(child)
                    end
                end
                PS.conns[#PS.conns + 1] = pGui.ChildAdded:Connect(function(child)
                    if PS.active and child:IsA("ScreenGui") then
                        watchScreenGuiForPopups(child)
                    end
                end)
            end

            syncNativePopupSettingOff()
            mutePopupRemoteListeners()
            hidePopupTemplates()
        else
            if not PS.active and next(PS.disabledGuis) == nil and #PS.mutedConns == 0 and PS.flippedNativeBtn == nil then
                return
            end
            PS.active = false
            disconnectShieldConns()
            restoreShieldState()
        end
    end

    function Perf.syncRepPopupShield()
        local anyRep = Config.Active and (Config.FastRep or Config.AIFastRep or Config.AutoRep)
        Perf.setRepPopupShield(Config.Active and Config.RepAntiLag and anyRep)
    end

    function Perf.handleRepAntiLagDesc(d)
        if not (Config.Active and Config.RepAntiLag and Runtime.RepGateOpen and (Config.FastRep or Config.AIFastRep or Config.AutoRep)) then return end
        if not (d and d.Parent) then return end
        if isOwnHubObj(d) then return end

        if d:IsA("Sound") then
            local now = M.clock()
            if (now - PS.lastSoundAllowT) < 0.35 then
                pcall(function() d.Volume = 0; if d.IsPlaying then d:Stop() end end)
            else
                PS.lastSoundAllowT = now
            end
            return
        end

        if d:IsA("GuiObject") or d:IsA("BillboardGui") then
            local bb = d:IsA("BillboardGui") and d or d:FindFirstAncestorOfClass("BillboardGui")
            if bb and bb:FindFirstAncestorOfClass("Workspace") and not (Player.Character and d:IsDescendantOf(Player.Character)) then
                return
            end
            local sg = d:FindFirstAncestorOfClass("ScreenGui")
            if sg and PS.suppressedHosts[sg] then return end
            local par = d.Parent
            if par and PS.suppressedContainers[par] then return end
            if hasProtectedGuiAncestor(d, sg) then return end

            local gl = sg and tostring(sg.Name or ""):lower() or ""
            if sg and (POPUP_GUI_EXACT[gl] or hasAnySub(gl, POPUP_GUI_KW)) then
                suppressPopupScreenGui(sg)
                return
            end

            if d:IsA("BillboardGui") then
                local bnl = tostring(d.Name or ""):lower()
                if hasAnySub(bnl, STAT_POPUP_KW) then
                    pcall(function() d.Enabled = false end)
                    queuePopupDestroy(d)
                end
                return
            end

            if looksLikeStatPopup(d) then
                local target = d
                if par and par:IsA("GuiObject") and par ~= sg and not isProtectedGuiName(par.Name) and looksLikeStatPopup(par) then
                    target = par
                end
                pcall(function() target.Visible = false end)
                queuePopupDestroy(target)
                local hostCont = target.Parent
                if hostCont and (hostCont == sg or hostCont:IsA("GuiObject") or hostCont:IsA("Folder")) then
                    recordBurstAndPromote(hostCont, sg)
                end
            end
        end
    end

    function Perf.sweepRepPopups()
        Perf.syncRepPopupShield()
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return end
        for _, sg in ipairs(pGui:GetChildren()) do
            if sg:IsA("ScreenGui") and not isOwnHubObj(sg) and not isProtectedGuiName(sg.Name) then
                local gl = tostring(sg.Name or ""):lower()
                if POPUP_GUI_EXACT[gl] or hasAnySub(gl, POPUP_GUI_KW) then
                    suppressPopupScreenGui(sg)
                else
                    for _, ch in ipairs(sg:GetChildren()) do
                        if ch:IsA("GuiObject") and ch.Visible and looksLikeStatPopup(ch) and not hasProtectedGuiDescendant(ch) then
                            pcall(function() ch.Visible = false end)
                            queuePopupDestroy(ch)
                        end
                    end
                end
            end
        end
    end
end

----------------------------------------------------------------
-- Cached Stat Pointers & Smooth Telemetry
----------------------------------------------------------------
do
    local STAT_ALIASES = {
        Strength = {"strength", "str", "power", "muscle", "force", "might", "fuerza", "forca", "força", "kekuatan"},
        Durability = {"durability", "dura", "toughness", "defense", "endurance", "stamina", "durabilidad", "resistencia", "durabilidade", "ketahanan"},
        Agility = {"agility", "agi", "speed", "velocidad", "velocidade", "agilidad", "agilidade", "kelincahan"},
        Rebirths = {"rebirths", "rebirth", "reb", "prestiges", "prestige", "renacimientos", "renacer", "renascimentos", "ascensions", "ascension"},
        RebirthCooldown = {"rebirthcooldown", "rebirthtimer", "rebcd", "rebirthcd", "nextrebirthtime", "rebirthdelay", "renacercooldown"},
        RequiredStrength = {"requiredstrength", "rebirthstrength", "nextrebirth", "reqstrength", "rebirthcost", "strengthrequired", "neededstrength", "rebirthreq", "fuerzarequerida", "costorebirth"},
    }
    local STAT_BOX_PRIORITY = {
        "leaderstats", "data", "stats", "playerdata", "profile",
        "values", "hiddenstats", "cooldowns", "info", "currencies", "statsfolder",
        "playerstats", "datos", "saveddata", "mainstats", "gamestats",
    }
    local RS_DATA_DIRS = {playerdata = true, data = true, profiles = true, playerstats = true, users = true, stats = true}
    local CachedObjs, MissingUntil = {}, {}

    function Telemetry.clearCache()
        CachedObjs = {}; MissingUntil = {}
        Telemetry.cachedGuiRebReq = nil
        Telemetry.cachedGuiRebReqForCount = nil
        Telemetry.lastGuiRebScan = 0
    end

    local function getStatContainers()
        local byLow, boxes, seenBox = {}, {}, {}
        for _, ch in ipairs(Player:GetChildren()) do
            local cl = ch.Name:lower()
            if not byLow[cl] then byLow[cl] = ch end
        end
        local function addBox(b)
            if b and not seenBox[b] then
                seenBox[b] = true
                boxes[#boxes + 1] = b
            end
        end
        for _, boxKey in ipairs(STAT_BOX_PRIORITY) do
            addBox(byLow[boxKey])
        end
        addBox(Player)
        for _, rsDir in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_DATA_DIRS[rsDir.Name:lower()] then
                local pNode = rsDir:FindFirstChild(Player.Name) or rsDir:FindFirstChild(tostring(Player.UserId))
                if pNode then addBox(pNode) end
            end
        end
        return boxes
    end

    local function matchStatAlias(nameLow, aliases, exactOnly)
        if exactOnly then
            for _, alias in ipairs(aliases) do
                if nameLow == alias then return true end
            end
            return false
        end
        for _, alias in ipairs(aliases) do
            if nameLow:find(alias, 1, true) then return true end
        end
        return false
    end

    function Telemetry.resolveStat(canonical)
        local cached = CachedObjs[canonical]
        if cached and cached.Parent then return cached end
        local now = M.clock()
        if MissingUntil[canonical] and now < MissingUntil[canonical] then return nil end
        local aliases = STAT_ALIASES[canonical] or {canonical:lower()}
        local allowReqWords = (canonical == "RequiredStrength")
        local boxes = getStatContainers()

        local function isBadStatSub(nl)
            if allowReqWords then return false end
            if nl:find("max") or nl:find("multi") or nl:find("pet") or nl:find("quest") or nl:find("streak") then
                return true
            end
            if nl:find("req") or nl:find("cost") or nl:find("need") or nl:find("next")
                or nl:find("boost") or nl:find("bonus") or nl:find("equip") or nl:find("price") then
                return true
            end
            if canonical ~= "Rebirths" and canonical ~= "RebirthCooldown" and nl:find("rebirth") then
                return true
            end
            if canonical == "Rebirths" and nl:find("strength") then
                return true
            end
            if canonical ~= "RebirthCooldown" then
                if nl:find("cooldown") or nl:find("timer") or nl:find("delay") or nl:find("rebirthcd") or nl:find("rebcd") then
                    return true
                end
            else
                if nl:find("gift") or nl:find("spin") or nl:find("wheel") or nl:find("daily")
                    or nl:find("punch") or nl:find("boss") or nl:find("chest") or nl:find("trade")
                    or nl:find("attack") or nl:find("skill") then
                    return true
                end
            end
            return false
        end

        for _, box in ipairs(boxes) do
            for _, c in ipairs(box:GetChildren()) do
                if c:IsA("ValueBase") and matchStatAlias(c.Name:lower(), aliases, true) then
                    CachedObjs[canonical] = c; MissingUntil[canonical] = nil; return c
                end
            end
        end

        for _, box in ipairs(boxes) do
            for _, c in ipairs(box:GetChildren()) do
                if c:IsA("ValueBase") then
                    local cl = c.Name:lower()
                    local badSub = isBadStatSub(cl)
                    if not badSub and matchStatAlias(cl, aliases, false) then
                        CachedObjs[canonical] = c; MissingUntil[canonical] = nil; return c
                    end
                end
            end
        end

        for _, box in ipairs(boxes) do
            if box ~= Player then
                for _, desc in ipairs(box:GetDescendants()) do
                    if desc:IsA("ValueBase") then
                        local dl = desc.Name:lower()
                        local badSub = isBadStatSub(dl)
                        if not badSub and matchStatAlias(dl, aliases, true) then
                            CachedObjs[canonical] = desc; MissingUntil[canonical] = nil; return desc
                        end
                    end
                end
            end
        end
        MissingUntil[canonical] = now + 4.0
        return nil
    end

    local function readAttrStatCI(canonical)
        local aliases = STAT_ALIASES[canonical] or {canonical:lower()}
        local boxes = getStatContainers()
        for _, box in ipairs(boxes) do
            local attrs = box:GetAttributes()
            for ak, av in pairs(attrs) do
                if matchStatAlias(tostring(ak):lower(), aliases, true) then return av end
            end
        end
        return nil
    end

    function Telemetry.getStatNum(canonical)
        local s = Telemetry.resolveStat(canonical)
        if s then
            local v = s.Value
            if type(v) == "number" then return v end
            if type(v) == "string" then return Core.parseSmartInput(v).num end
            return tonumber(v) or 0
        end
        local attr = Player:GetAttribute(canonical)
        if attr == nil then attr = readAttrStatCI(canonical) end
        if type(attr) == "number" then return attr end
        if type(attr) == "string" then return Core.parseSmartInput(attr).num end
        return 0
    end

    local function parseTimerCdValue(n, now)
        if n > 1e8 then return M.max(0, n - os.time())
        elseif n > (now + 1) and n < 1e7 then return M.max(0, n - now)
        else return M.max(0, n) end
    end

    function Telemetry.readServerRebirthCd(now)
        local obj = Telemetry.resolveStat("RebirthCooldown")
        if obj then
            local n = tonumber(obj.Value)
            if n ~= nil then return parseTimerCdValue(n, now) end
        end
        for _, attrName in ipairs({"RebirthCooldown", "rebirthCooldown", "Cooldown", "rebirthTimer"}) do
            local n = tonumber(Player:GetAttribute(attrName))
            if n ~= nil then return parseTimerCdValue(n, now) end
        end
        local attrCI = tonumber(readAttrStatCI("RebirthCooldown"))
        if attrCI ~= nil then return parseTimerCdValue(attrCI, now) end
        return nil
    end

    local SKIP_REB_GUI = {Chat = true, BubbleChat = true, Freecam = true, FreeCamera = true, TouchGui = true}

    local function scanGuiRebirthLabels(gui, strictReb)
        for _, d in ipairs(gui:GetDescendants()) do
            if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible and d.Text and d.Text ~= "" then
                local clean = tostring(d.Text):gsub("<[^>]+>", "")
                local low = clean:lower()
                local ancName = (d.Parent and d.Parent.Name or ""):lower()
                local relevant
                if strictReb then
                    local hasReb = low:find("rebirth") or low:find("prestige") or low:find("renac") or low:find("renasc") or ancName:find("rebirth") or ancName:find("renac")
                    local hasReq = low:find("strength") or low:find("str") or low:find("fuerza") or low:find("forca") or low:find("força")
                        or low:find("require") or low:find("requer") or low:find("need") or low:find("necesit") or low:find("cost") or low:find("custo")
                    relevant = hasReb and hasReq
                else
                    relevant = low:find("rebirth") or low:find("prestige") or low:find("renac") or low:find("renasc")
                        or low:find("require") or low:find("requer") or low:find("need") or low:find("necesit") or low:find("cost") or low:find("custo")
                        or low:find("strength") or low:find("str") or low:find("fuerza") or low:find("forca") or low:find("força")
                        or ancName:find("rebirth") or ancName:find("require") or ancName:find("renac")
                end
                if relevant and not (low:find("robux") or low:find("gem") or low:find("coin") or low:find("pet")) then
                    local rawNum = clean:match("/%s*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Rr]equir[ed]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Rr]equer[a-z]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Nn]eed[ed]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Nn]ecesit[a-z]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Cc]ost[eo]?[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Cc]usto[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("([%d%.,]+%s*[a-zA-Z]*)%s*[Ss]trength")
                        or clean:match("([%d%.,]+%s*[a-zA-Z]*)%s*[Ff]uerza")
                        or clean:match("[Ss]trength[:%s%-]+([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Ff]uerza[:%s%-]+([%d%.,]+%s*[a-zA-Z]*)")
                    if rawNum then
                        local parsed = Core.parseSmartInput(rawNum)
                        if parsed.num and not parsed.isNaN and not parsed.isInf and parsed.num >= 100 then
                            return parsed.num
                        end
                    end
                end
            end
        end
        return nil
    end

    local function readGuiRebirthReq(curReb)
        local now = M.clock()
        if Telemetry.cachedGuiRebReqForCount == curReb and (now - Telemetry.lastGuiRebScan < 1.5) then
            return Telemetry.cachedGuiRebReq
        end
        Telemetry.lastGuiRebScan = now
        Telemetry.cachedGuiRebReqForCount = curReb

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then Telemetry.cachedGuiRebReq = nil; return nil end
        local fallbackGuis = {}
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Enabled ~= false and not SKIP_REB_GUI[gui.Name]
                and not (Runtime.UI.GUI and (gui == Runtime.UI.GUI or gui:IsDescendantOf(Runtime.UI.GUI)))
                and not (Runtime.UI.ToggleGui and (gui == Runtime.UI.ToggleGui or gui:IsDescendantOf(Runtime.UI.ToggleGui))) then
                local gn = gui.Name:lower()
                if gn:find("rebirth") or gn:find("prestige") or gn:find("stats") or gn:find("main") or gn:find("hud") or gn:find("gui") then
                    local found = scanGuiRebirthLabels(gui, false)
                    if found then
                        Telemetry.cachedGuiRebReq = found
                        return found
                    end
                else
                    fallbackGuis[#fallbackGuis + 1] = gui
                end
            end
        end
        for _, gui in ipairs(fallbackGuis) do
            local found = scanGuiRebirthLabels(gui, true)
            if found then
                Telemetry.cachedGuiRebReq = found
                return found
            end
        end
        Telemetry.cachedGuiRebReq = nil
        return nil
    end

    function Telemetry.getNextRebirthReq(curReb)
        local req = Telemetry.getStatNum("RequiredStrength")
        if req > 0 then return req end
        local guiReq = readGuiRebirthReq(curReb)
        if guiReq and guiReq > 0 then return guiReq end
        return 25000 + M.max(0, M.floor(curReb or 0)) * 25000
    end

    function Telemetry.newGainPred(init) return {lastVal = init, lastSampleTime = M.clock(), emaRatePerSec = 0, samples = 0} end
    function Telemetry.updateGainPred(pred, curVal, now, isActive, totalGained, totalElapsed)
        if not isActive then pred.lastVal = curVal; pred.lastSampleTime = now; pred.emaRatePerSec = 0; pred.samples = 0; return 0 end
        local dt = now - pred.lastSampleTime
        if dt >= 0.25 then
            local instRate = M.max(0, curVal - (pred.lastVal or curVal)) / dt
            pred.emaRatePerSec = (pred.samples == 0) and instRate or (pred.emaRatePerSec * 0.72 + instRate * 0.28)
            pred.samples += 1; pred.lastVal = curVal; pred.lastSampleTime = now
        end
        local sessionAvg = (totalGained > 0 and totalElapsed >= 1) and (totalGained / totalElapsed) or 0
        if pred.emaRatePerSec > 0 and sessionAvg > 0 then return (pred.emaRatePerSec * 0.65) + (sessionAvg * 0.35) end
        return M.max(pred.emaRatePerSec, sessionAvg)
    end

    function Telemetry.newTracker() return {buckets = table.create(20, 0), currentIdx = 1, lastStep = M.clock(), firstEventT = nil, smoothRate = 0} end
    function Telemetry.recordEvent(tr, count)
        local now = M.clock()
        if not tr.firstEventT then tr.firstEventT = now - 0.0055 end
        local steps = M.floor((now - tr.lastStep) / 0.05)
        if steps > 0 then
            for _ = 1, M.min(steps, 20) do tr.currentIdx = (tr.currentIdx % 20) + 1; tr.buckets[tr.currentIdx] = 0 end
            tr.lastStep = tr.lastStep + steps * 0.05
        end
        tr.buckets[tr.currentIdx] += (count or 1)
    end
    function Telemetry.sampleRate(tr, dt, isActive)
        local now = M.clock()
        local steps = M.floor((now - tr.lastStep) / 0.05)
        if steps > 0 then
            for _ = 1, M.min(steps, 20) do tr.currentIdx = (tr.currentIdx % 20) + 1; tr.buckets[tr.currentIdx] = 0 end
            tr.lastStep = tr.lastStep + steps * 0.05
        end
        if not isActive then tr.smoothRate = 0; tr.firstEventT = nil; return 0 end
        local sum = 0
        for i = 1, 20 do sum += tr.buckets[i] end
        local windowSec = tr.firstEventT and M.clamp(now - tr.firstEventT, 0.0055, 1.0) or 1.0
        local instRate = sum / windowSec
        if tr.smoothRate <= 0 then
            tr.smoothRate = instRate
        else
            local alpha = 1 - math.exp(-M.clamp(dt or 0.016, 0.001, 0.25) * 22)
            tr.smoothRate += (instRate - tr.smoothRate) * alpha
        end
        if M.abs(instRate - tr.smoothRate) < 0.15 then tr.smoothRate = instRate end
        return tr.smoothRate
    end

    function Telemetry.resetStrength()
        Telemetry.strStartTime = M.clock()
        local s, d = Telemetry.getStatNum("Strength"), Telemetry.getStatNum("Durability")
        Telemetry.baseStr = (s > 0) and s or nil; Telemetry.baseDura = (d > 0) and d or nil
        Telemetry.strPredictor = Telemetry.newGainPred(Telemetry.baseStr)
        Telemetry.duraPredictor = Telemetry.newGainPred(Telemetry.baseDura)
        Telemetry.repTracker = Telemetry.newTracker()
    end
    function Telemetry.resetRebirth()
        Telemetry.rebStartTime = M.clock()
        local r = Telemetry.getStatNum("Rebirths")
        Telemetry.baseReb = (r > 0) and r or nil; Telemetry.lastRebGainPerCycle = 0
    end

    local GP_SETTING_BOXES = {
        "Settings", "settings", "Data", "data", "Stats", "stats", "PlayerData",
        "Gamepasses", "gamepasses", "Values", "Profile", "HiddenStats", "Options", "Config",
    }
    local GP_SKIP_GUIS = {Chat = true, BubbleChat = true, Freecam = true, TouchGui = true}

    local function isAutoRebKeyName(rawName)
        local compact = tostring(rawName or ""):lower():gsub("[%s_%-%./]", "")
        return compact == "autorebirth"
            or compact == "autorebirthenabled"
            or compact == "autorebirthon"
            or compact == "autorebirthactive"
            or compact == "autorebirthtoggle"
            or compact == "isautorebirth"
            or compact == "isautorebirthing"
            or compact == "autorebirths"
    end

    local function isOwnHubGui(gui)
        return (Runtime.UI.GUI and (gui == Runtime.UI.GUI or gui:IsDescendantOf(Runtime.UI.GUI)))
            or (Runtime.UI.ToggleGui and (gui == Runtime.UI.ToggleGui or gui:IsDescendantOf(Runtime.UI.ToggleGui)))
            or (gui ~= nil and (gui.Name:sub(1, 3) == "AX_" or gui.Name:sub(1, 4) == "AXF_" or gui:GetAttribute("YuiHubInstance") ~= nil))
    end

    local function scanInGameAutoRebirthState()
        local isOn, boolVals, attrHosts, activeBtns = false, {}, {}, {}
        local roots = {Player}
        for _, boxName in ipairs(GP_SETTING_BOXES) do
            local f = Player:FindFirstChild(boxName)
            if f then roots[#roots + 1] = f end
        end
        for _, r in ipairs(roots) do
            for ak, av in pairs(r:GetAttributes()) do
                if isAutoRebKeyName(ak) then
                    local alv = (type(av) == "string") and av:lower() or nil
                    if av == true or alv == "on" or alv == "true" or alv == "enabled" then
                        isOn = true
                        attrHosts[#attrHosts + 1] = {inst = r, key = ak}
                    end
                end
            end
            for _, ch in ipairs(r:GetChildren()) do
                if ch:IsA("ValueBase") and isAutoRebKeyName(ch.Name) then
                    local v = ch.Value
                    local vl = (type(v) == "string") and v:lower() or nil
                    if v == true or vl == "on" or vl == "true" or vl == "enabled" then
                        isOn = true
                        boolVals[#boolVals + 1] = ch
                    end
                end
            end
        end

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if pGui then
            for _, gui in ipairs(pGui:GetChildren()) do
                if gui:IsA("ScreenGui") and not GP_SKIP_GUIS[gui.Name] and not isOwnHubGui(gui) then
                    local gl = gui.Name:lower()
                    if not (gl:find("shop") or gl:find("store") or gl:find("robux") or gl:find("popup") or gl:find("chat")) then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if d:IsA("GuiButton") then
                                local ownTxt = d:IsA("TextButton") and tostring(d.Text or ""):gsub("<[^>]+>", " "):lower() or ""
                                local ctxParts = {d.Name:lower(), ownTxt}
                                local cur = d.Parent
                                for _ = 1, 3 do
                                    if not cur or cur == gui then break end
                                    ctxParts[#ctxParts + 1] = cur.Name:lower()
                                    cur = cur.Parent
                                end
                                for _, ch in ipairs(d:GetDescendants()) do
                                    if ch:IsA("TextLabel") and ch.Text and #ch.Text <= 40 then
                                        ctxParts[#ctxParts + 1] = ch.Text:gsub("<[^>]+>", " "):lower()
                                    end
                                end
                                local ctx = table.concat(ctxParts, " ")
                                local isBuy = ctx:find("robux", 1, true) or ctx:find("r$", 1, true)
                                    or ctx:find("buy", 1, true) or ctx:find("purchase", 1, true)
                                    or ctx:find("shop", 1, true) or ctx:find("store", 1, true)
                                    or ctx:find("unlock", 1, true) or ctx:find("owned", 1, true)
                                if not isBuy and ctx:find("auto", 1, true) and ctx:find("rebirth", 1, true) then
                                    local saysOff = (ctx:find("%f[%a]off%f[%A]") ~= nil)
                                        or (ctx:find("disabled", 1, true) ~= nil)
                                        or (ctx:find("inactive", 1, true) ~= nil)
                                    local saysOn = (not saysOff) and (
                                        (ctx:find("%f[%a]on%f[%A]") ~= nil)
                                        or (ctx:find("enabled", 1, true) ~= nil)
                                        or (ctx:find("active", 1, true) ~= nil)
                                        or (ctx:find("disable", 1, true) ~= nil)
                                        or (ctx:find("stop", 1, true) ~= nil)
                                        or (ctx:find("✓", 1, true) ~= nil)
                                        or (ctx:find("✔", 1, true) ~= nil)
                                    )
                                    local looksGreen = false
                                    if not saysOff and not saysOn then
                                        local function checkGreenCol(c)
                                            return c and (c.G > c.R + 0.14) and (c.G > c.B + 0.10) and (c.G > 0.45)
                                        end
                                        if d.BackgroundTransparency < 0.85 and checkGreenCol(d.BackgroundColor3) then
                                            looksGreen = true
                                        elseif d:IsA("ImageButton") and checkGreenCol(d.ImageColor3) then
                                            looksGreen = true
                                        else
                                            for _, sub in ipairs(d:GetChildren()) do
                                                if (sub:IsA("Frame") and sub.BackgroundTransparency < 0.85 and checkGreenCol(sub.BackgroundColor3))
                                                    or (sub:IsA("ImageLabel") and sub.ImageTransparency < 0.85 and checkGreenCol(sub.ImageColor3)) then
                                                    looksGreen = true
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    if saysOn or looksGreen or (isOn and not saysOff) then
                                        isOn = true
                                        activeBtns[#activeBtns + 1] = d
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        return isOn, boolVals, attrHosts, activeBtns
    end

    function Telemetry.disableGamepassAutoRebirth(forceNow)
        local now = M.clock()
        if not forceNow and (now - (Telemetry.lastGamepassDisableT or 0)) < 0.90 then
            return false
        end
        Telemetry.lastGamepassDisableT = now

        local gpOn, boolVals, attrHosts, activeBtns = scanInGameAutoRebirthState()
        local acted = false

        -- 1. Idempotent explicit-false disable on any discovered settings / setAutoRebirth remotes (NEVER toggles ON)
        if gpOn or forceNow then
            for _, rem in ipairs(Remotes.autoRebirthSettingRemotes or {}) do
                if rem and rem.Parent then
                    local rn = rem.Name:lower()
                    local isSettingRem = rn:find("setting", 1, true) ~= nil
                    local isSetOnly = rn:find("set", 1, true) ~= nil
                    local payloads = {}
                    if isSettingRem then
                        payloads = {
                            {"autoRebirth", false},
                            {"AutoRebirth", false},
                            {"Auto Rebirth", false},
                            {"changeSetting", "autoRebirth", false},
                            {"changeSetting", "AutoRebirth", false},
                        }
                    elseif isSetOnly then
                        payloads = {{false}, {"autoRebirth", false}}
                    elseif gpOn then
                        -- Only fire toggle-style autoRebirth remotes when confirmed ON
                        payloads = {{false}, {"off"}, {}}
                    end
                    for _, args in ipairs(payloads) do
                        if rem:IsA("RemoteFunction") then
                            task.spawn(function()
                                if #args == 0 then pcall(rem.InvokeServer, rem)
                                else pcall(rem.InvokeServer, rem, table.unpack(args, 1, #args)) end
                            end)
                        else
                            if #args == 0 then pcall(rem.FireServer, rem)
                            else pcall(rem.FireServer, rem, table.unpack(args, 1, #args)) end
                        end
                        acted = true
                    end
                end
            end
        end

        -- 2. Fire the in-game Auto Rebirth gamepass GUI button ONLY when confirmed ON
        if gpOn and #activeBtns > 0 then
            for _, btn in ipairs(activeBtns) do
                if Core.fireGuiButton(btn) then
                    acted = true
                end
            end
        end

        -- 3. Local client-side BoolValue / Attribute safety verification after 0.25s
        if gpOn and (#boolVals > 0 or #attrHosts > 0) then
            acted = true
            task.delay(0.25, function()
                if not (Config.Active and Config.RebirthTargetEnabled and Telemetry.rebTargetReached) then return end
                for _, bv in ipairs(boolVals) do
                    pcall(function()
                        if bv and bv.Parent then
                            if bv:IsA("BoolValue") and bv.Value == true then
                                bv.Value = false
                            elseif bv:IsA("StringValue") and (bv.Value:lower() == "on" or bv.Value:lower() == "true" or bv.Value:lower() == "enabled") then
                                bv.Value = "Off"
                            end
                        end
                    end)
                end
                for _, ah in ipairs(attrHosts) do
                    pcall(function()
                        if ah.inst and ah.inst.Parent then
                            local curV = ah.inst:GetAttribute(ah.key)
                            if curV == true then ah.inst:SetAttribute(ah.key, false) end
                        end
                    end)
                end
            end)
        end

        if gpOn and acted then
            Telemetry.gamepassAutoRebDisabled = true
        end
        return gpOn and acted
    end

    function Telemetry.enforceRebirthTarget(curReb, instantForce)
        if not Config.RebirthTargetEnabled then
            Telemetry.rebTargetReached = false
            return false
        end
        local target = tonumber(Config.RebirthTargetValue)
        if target == nil or target ~= target then target = 0 end
        if target == M.huge then
            -- Inf = non-stop rebirth (never stops)
            Telemetry.rebTargetReached = false
            return false
        end
        local cur = (curReb ~= nil) and curReb or Telemetry.getStatNum("Rebirths")
        if cur >= target then
            local wasReached = Telemetry.rebTargetReached
            Telemetry.rebTargetReached = true
            if Config.AutoRebirth then
                Runtime.SessionTokens.reb += 1
                Telemetry.rebCooldownLeft = 0
                if Runtime.Setters and Runtime.Setters.AutoRebirth then
                    Runtime.Setters.AutoRebirth(false, true)
                else
                    Config.AutoRebirth = false
                end
            end
            Telemetry.disableGamepassAutoRebirth(instantForce or (not wasReached))
            return true
        else
            Telemetry.rebTargetReached = false
            Telemetry.gamepassAutoRebDisabled = false
            return false
        end
    end
    function Telemetry.resetPunch()
        Telemetry.punStartTime = M.clock(); Telemetry.punchesTotal = 0
        Telemetry.punchTracker = Telemetry.newTracker()
    end

    Telemetry.strPredictor = Telemetry.newGainPred(nil)
    Telemetry.duraPredictor = Telemetry.newGainPred(nil)
    Telemetry.repTracker = Telemetry.newTracker()
    Telemetry.punchTracker = Telemetry.newTracker()
end
----------------------------------------------------------------

----------------------------------------------------------------
-- Centered, Moveable NEURAL AI SCANNER v5 (Deep Parallel Risk Score + Anti-Cheat/Honeypot & Staff Audit)
----------------------------------------------------------------
local ThreatScanner = {
    playerCache = {},
    securityAudit = {trapRemotes = 0, acScripts = 0, trapNames = {}},
    lastRiskScore = 0,
}
do
    local THREAT_KW = {
        "co-owner","co owner","coowner","owner","founder","creator",
        "administrator","admin","moderator","mod","staff","developer",
        "dev","tester","qa","scripter","builder","modeler","contributor",
        "manager","director","head","supervisor","support","helper"
    }

    local function matchStaffKw(str)
        if not str or str == "" then return nil end
        local low = str:lower()
        for _, kw in ipairs(THREAT_KW) do
            if low:find("%f[%a]" .. kw:gsub("%-", "%%-") .. "%f[%A]") then return kw:upper() end
        end
        return nil
    end

    function ThreatScanner.inspectPlayer(plr, forceFresh)
        if not plr then return nil end
        local uid = plr.UserId
        local cached = (not forceFresh) and ThreatScanner.playerCache[uid] or nil
        if cached and (M.clock() - cached.t < 45) then
            return cached.res
        end
        local reasons, severity = {}, "HIGH"

        if game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid == game.CreatorId then
            reasons[#reasons + 1] = "Game Owner (CreatorId Match)"; severity = "CRITICAL"
        end

        -- Non-yielding local attribute / leaderstats / tag / tool checks first (instant 0ms!)
        pcall(function()
            for attrName, attrVal in pairs(plr:GetAttributes()) do
                local kLow = tostring(attrName):lower()
                if (kLow:find("admin") or kLow:find("staff") or kLow:find("owner") or kLow:find("mod") or kLow:find("dev") or kLow:find("tester"))
                    and (attrVal == true or (type(attrVal) == "number" and attrVal > 0)) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Flag: %s=%s", tostring(attrName), tostring(attrVal))
                elseif type(attrVal) == "string" and matchStaffKw(attrVal) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Role: %s", attrVal)
                end
            end
        end)

        pcall(function()
            for _, box in ipairs({plr, plr:FindFirstChild("leaderstats")}) do
                if box then
                    for _, c in ipairs(box:GetChildren()) do
                        if c:IsA("ValueBase") then
                            local cn = c.Name:lower()
                            if (cn:find("admin") or cn:find("staff") or cn:find("mod") or cn:find("dev") or cn:find("tester") or cn:find("owner"))
                                and (c.Value == true or (type(c.Value) == "number" and c.Value > 0)) then
                                reasons[#reasons + 1] = "ValueObj: " .. c.Name
                            elseif type(c.Value) == "string" and (cn:find("rank") or cn:find("role") or cn:find("tag") or cn:find("title")) and matchStaffKw(c.Value) then
                                reasons[#reasons + 1] = "Rank Tag: " .. c.Value
                            end
                        end
                    end
                end
            end
        end)

        if plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                for _, bb in ipairs(head:GetChildren()) do
                    if bb:IsA("BillboardGui") then
                        for _, d in ipairs(bb:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Text ~= "" and matchStaffKw(d.Text) then
                                reasons[#reasons + 1] = "Overhead Tag: " .. d.Text:sub(1, 24); break
                            end
                        end
                    end
                end
            end
        end
        for _, box in ipairs({plr:FindFirstChildOfClass("Backpack"), plr.Character}) do
            if box then
                for _, item in ipairs(box:GetChildren()) do
                    if item:IsA("Tool") then
                        local tn = item.Name:lower()
                        if tn:find("admin") or tn:find("ban") or tn:find("kick") or tn:find("btools") or tn:find("mod") or tn:find("staff") then
                            reasons[#reasons + 1] = "Staff Tool: " .. item.Name
                        end
                    end
                end
            end
        end
        pcall(function()
            if plr.Team and plr.Team.Name ~= "" then
                local tKw = matchStaffKw(plr.Team.Name)
                if tKw then reasons[#reasons + 1] = "Staff Team: " .. plr.Team.Name end
            end
        end)
        for _, nStr in ipairs({plr.Name, plr.DisplayName}) do
            if nStr and (nStr:find("%[") or nStr:find("_")) then
                local kw = matchStaffKw(nStr)
                if kw then reasons[#reasons + 1] = M.fmtStr("Name Tag [%s]", kw); break end
            end
        end

        -- Parallel timeout-guarded network checks (Roblox Admin + Creator Group + Creator Friend Advisory)
        local netDone = 0
        local hasGroupCheck = (game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0)
        local hasFriendCheck = (game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid ~= game.CreatorId and uid ~= Player.UserId)
        local netTotal = 1 + (hasGroupCheck and 1 or 0) + (hasFriendCheck and 1 or 0)
        task.spawn(function()
            local okRbx, isRbxAdmin = pcall(plr.IsInGroup, plr, 1200769)
            if okRbx and isRbxAdmin then
                reasons[#reasons + 1] = "Roblox Official Staff/Admin"; severity = "CRITICAL"
            end
            netDone += 1
        end)
        if hasGroupCheck then
            task.spawn(function()
                local okRank, rank = pcall(plr.GetRankInGroup, plr, game.CreatorId)
                local okRole, role = pcall(plr.GetRoleInGroup, plr, game.CreatorId)
                if okRole and type(role) == "string" and role ~= "" then
                    if matchStaffKw(role) then
                        reasons[#reasons + 1] = M.fmtStr("Group Role: %s (Rank %d)", role, tonumber(rank) or 0)
                        severity = "CRITICAL"
                    elseif okRank and type(rank) == "number" and rank >= 150 then
                        reasons[#reasons + 1] = M.fmtStr("High Group Rank: %s (%d)", role, rank)
                        severity = "CRITICAL"
                    end
                end
                netDone += 1
            end)
        end
        if hasFriendCheck then
            task.spawn(function()
                local okFr, isFriend = pcall(plr.IsFriendsWith, plr, game.CreatorId)
                if okFr and isFriend == true then
                    reasons[#reasons + 1] = "Friends With Game Creator"
                    if severity ~= "CRITICAL" and #reasons == 1 then severity = "MEDIUM" end
                end
                netDone += 1
            end)
        end
        local waitT0 = M.clock()
        while netDone < netTotal and (M.clock() - waitT0) < 1.15 do
            task.wait(0.03)
        end

        local res = nil
        if #reasons > 0 then
            local pts = (severity == "CRITICAL" and 90) or (severity == "HIGH" and 60) or 28
            res = {player = plr, username = plr.Name, displayName = plr.DisplayName, userId = uid, severity = severity, riskPts = pts, reasons = reasons}
        end
        ThreatScanner.playerCache[uid] = {res = res, t = M.clock()}
        return res
    end

    local AC_SURFACE_KW = {"anticheat", "anti_cheat", "antiexploit", "honeypot", "exploitdetect", "cheatdetect", "banremote", "kickremote", "flagplayer", "securitycheck"}

    function ThreatScanner.auditSecuritySurface()
        local trapRemotes, acScripts, sampleNames = 0, 0, {}
        local function scanContainer(root, limit)
            if not root then return end
            local n = 0
            for _, d in ipairs(root:GetDescendants()) do
                n += 1
                if n > limit then break end
                local dl = d.Name:lower()
                if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    for _, kw in ipairs(AC_SURFACE_KW) do
                        if dl:find(kw, 1, true) then
                            trapRemotes += 1
                            if #sampleNames < 3 then sampleNames[#sampleNames + 1] = d.Name end
                            break
                        end
                    end
                elseif d:IsA("LocalScript") then
                    for _, kw in ipairs(AC_SURFACE_KW) do
                        if dl:find(kw, 1, true) then
                            acScripts += 1
                            if #sampleNames < 3 then sampleNames[#sampleNames + 1] = d.Name end
                            break
                        end
                    end
                end
            end
        end
        pcall(scanContainer, ReplicatedStorage, 1800)
        pcall(scanContainer, Player:FindFirstChildOfClass("PlayerScripts"), 400)
        ThreatScanner.securityAudit = {trapRemotes = trapRemotes, acScripts = acScripts, trapNames = sampleNames}
        return ThreatScanner.securityAudit
    end

    function ThreatScanner.computeRiskScore(threats, secAudit)
        local score = 0
        for _, t in ipairs(threats or {}) do
            score += tonumber(t.riskPts) or ((t.severity == "CRITICAL" and 90) or (t.severity == "HIGH" and 60) or 28)
        end
        if secAudit then
            score += M.min(15, (secAudit.trapRemotes or 0) * 5)
            score += M.min(10, (secAudit.acScripts or 0) * 5)
        end
        score = M.clamp(score, 0, 100)
        ThreatScanner.lastRiskScore = score
        local tier = (score >= 75 and "CRITICAL") or (score >= 50 and "ELEVATED") or (score >= 20 and "CAUTION") or "SAFE"
        return score, tier
    end

    function ThreatScanner.auditServerParallel(forceFresh, maxWaitSec)
        local allPlayers = Players:GetPlayers()
        local threats = {}
        local doneCount = 0
        local total = #allPlayers
        for _, plr in ipairs(allPlayers) do
            task.spawn(function()
                local okI, t = pcall(ThreatScanner.inspectPlayer, plr, forceFresh)
                if okI and t then threats[#threats + 1] = t end
                doneCount += 1
            end)
        end
        local t0 = M.clock()
        local cap = maxWaitSec or 1.45
        while doneCount < total and (M.clock() - t0) < cap do
            task.wait(0.03)
        end
        return threats, allPlayers
    end

    function ThreatScanner.runLoadingScanner(onProceed, onAbort)
        local LoadGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 501, IgnoreGuiInset = true})
        Core.protectGui(LoadGui)

        local Backdrop = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(7, 5, 12), BackgroundTransparency = 0.08}, LoadGui)
        UILib.gradient(Backdrop, Color3.fromRGB(20, 10, 32), Color3.fromRGB(6, 4, 11), 45)

        local Card = UILib.new("Frame", {
            Size = UDim2.fromOffset(524, 392),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Bg,
            BorderSizePixel = 0,
            Active = true,
        }, Backdrop)
        UILib.corner(Card, UDim.new(0, 12))
        local cardStroke = UILib.stroke(Card, Theme.Stroke, 1.6)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        local minDim = M.min(vp.X, vp.Y)
        local baseScale = minDim < 580 and M.clamp(minDim / 550, 0.72, 1) or 1
        local cardScale = UILib.new("UIScale", {Scale = baseScale * 0.92}, Card)
        TweenService:Create(cardScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseScale}):Play()

        local TopHeader = UILib.new("Frame", {Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = Theme.Header, BorderSizePixel = 0, Active = true}, Card)
        UILib.corner(TopHeader, UDim.new(0, 12))
        UILib.gradient(TopHeader, Color3.fromRGB(52, 18, 68), Color3.fromRGB(20, 14, 36), 0)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -124, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
            Text = "🌸 Yui Hub Free  |  AI SCANNER v5 [LITE]",
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
        }, TopHeader)

        local RiskPill = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(106, 20), Position = UDim2.new(1, -114, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(26, 20, 42), Text = "🔍 AUDITING...",
            TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8,
        }, TopHeader)
        UILib.corner(RiskPill, UDim.new(1, 0))
        local riskStroke = UILib.stroke(RiskPill, Theme.CyberCyan, 1, 0.25)

        local dragConns = {}
        local edge = 14
        local cD1, cD2 = Core.makeWindowDraggable(Card, {
            TopHeader,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
        })
        dragConns[1], dragConns[2] = cD1, cD2

        -- Live Telemetry Banner (Executor, Ping, Mem, Remotes, Health Score)
        local MetricStrip = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 22), Position = UDim2.fromOffset(10, 40),
            BackgroundColor3 = Theme.Card, BorderSizePixel = 0,
        }, Card)
        UILib.corner(MetricStrip, UDim.new(0, 6))
        UILib.stroke(MetricStrip, Theme.Stroke, 1, 0.45)
        local MetricLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -12, 1, 0), Position = UDim2.fromOffset(6, 0), BackgroundTransparency = 1,
            Text = M.fmtStr("VM: %s  |  Ping: --ms  |  Mem: --MB  |  Remotes: --  |  Score: --%%", Core.ExecutorName),
            TextColor3 = Theme.SakuraSoft, Font = Enum.Font.GothamSemibold, TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        }, MetricStrip)

        local StatusText = UILib.new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 15), Position = UDim2.fromOffset(10, 65), BackgroundTransparency = 1,
            Text = "[AI-v5] Running deep parallel VM, anti-cheat trap, boss & staff risk audit...",
            TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamMedium, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
        }, Card)

        local BarBg = UILib.new("Frame", {Size = UDim2.new(1, -20, 0, 7), Position = UDim2.fromOffset(10, 82), BackgroundColor3 = Color3.fromRGB(16, 12, 26), BorderSizePixel = 0}, Card)
        UILib.corner(BarBg, UDim.new(1, 0)); UILib.stroke(BarBg, Theme.Stroke, 1)
        local BarFill = UILib.new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Theme.SakuraPink, BorderSizePixel = 0}, BarBg)
        UILib.corner(BarFill, UDim.new(1, 0)); UILib.gradient(BarFill, Theme.SakuraPink, Theme.CyberCyan, 0)

        local ScanTabBar = UILib.new("Frame", {Size = UDim2.new(1, -20, 0, 24), Position = UDim2.fromOffset(10, 94), BackgroundTransparency = 1}, Card)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3)}, ScanTabBar)

        local ScanListFrame = UILib.new("ScrollingFrame", {
            Size = UDim2.new(1, -20, 0, 222), Position = UDim2.fromOffset(10, 122), BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.SakuraPink,
            AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
        }, Card)
        UILib.corner(ScanListFrame, UDim.new(0, 8)); UILib.stroke(ScanListFrame, Theme.Stroke, 1)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, ScanListFrame)
        UILib.new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, ScanListFrame)

        local ScanCategories = {
            {key = "ALL", label = "All (0)", w = 0.140},
            {key = "PERFECT", label = "✅ Perf (0)", w = 0.165},
            {key = "PARTIAL", label = "⚡ Part (0)", w = 0.165},
            {key = "RESTRICTED", label = "⚠️ Rest (0)", w = 0.165},
            {key = "ERROR", label = "❌ Err (0)", w = 0.125},
            {key = "THREAT", label = "🛡️ Threats", w = 0.240},
        }
        local scanTabBtns, allScanRows, detectedThreats, activeFilter = {}, {}, {}, "ALL"
        local threatGlowStroke, safeRowFrame = nil, nil

        local function applyScanFilter(filterKey)
            activeFilter = filterKey
            local hasThreat = #detectedThreats > 0
            for k, btn in pairs(scanTabBtns) do
                if k == "THREAT" and hasThreat then
                    btn.BackgroundColor3 = (filterKey == "THREAT") and Theme.ThreatRed or Color3.fromRGB(130, 16, 36)
                    btn.TextColor3 = Theme.Text
                else
                    btn.BackgroundColor3 = (k == filterKey) and Theme.TabPill or Theme.Card
                    btn.TextColor3 = (k == filterKey) and Theme.Text or Theme.Muted
                end
            end
            for _, r in ipairs(allScanRows) do
                if filterKey == "THREAT" then r.frame.Visible = (r.cat == "THREAT")
                elseif filterKey == "ALL" then r.frame.Visible = (r.cat ~= "THREAT") or hasThreat
                else r.frame.Visible = (r.cat == filterKey) end
            end
        end

        for _, sc in ipairs(ScanCategories) do
            local b = UILib.new("TextButton", {
                Size = UDim2.new(sc.w, -3, 1, 0),
                BackgroundColor3 = (sc.key == "ALL") and Theme.TabPill or Theme.Card,
                Text = sc.label, TextColor3 = (sc.key == "ALL") and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 3,
            }, ScanTabBar)
            UILib.corner(b, UDim.new(0, 5))
            if sc.key == "THREAT" then threatGlowStroke = UILib.stroke(b, Theme.ThreatRed, 1.5, 0.96) end
            scanTabBtns[sc.key] = b
            b.MouseButton1Click:Connect(function() Core.playMeowSFX(); applyScanFilter(sc.key) end)
        end

        local RescanBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(78, 30), Position = UDim2.new(1, -242, 1, -38),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54), Text = "🔄 Re-Scan", TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold, TextSize = 9, Active = false, AutoButtonColor = false,
        }, Card)
        UILib.corner(RescanBtn, UDim.new(0, 7)); UILib.stroke(RescanBtn, Theme.CyberCyan, 1, 0.45); UILib.attachPressSpring(RescanBtn)

        local ProceedBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(148, 30), Position = UDim2.new(1, -158, 1, -38),
            BackgroundColor3 = Color3.fromRGB(40, 30, 56), Text = "⏳ TURBO SCAN...", TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamBold, TextSize = 10, Active = false, AutoButtonColor = false,
        }, Card)
        UILib.corner(ProceedBtn, UDim.new(0, 7))
        local proceedStroke = UILib.stroke(ProceedBtn, Theme.Stroke, 1.2)
        UILib.attachPressSpring(ProceedBtn)

        local SummaryLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -258, 0, 32), Position = UDim2.fromOffset(10, 353), BackgroundTransparency = 1,
            Text = "Parallel VM, remote surface & staff security scan in progress...",
            TextColor3 = Theme.Muted, Font = Enum.Font.GothamMedium, TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
        }, Card)

        local counts = {PERFECT = 0, PARTIAL = 0, RESTRICTED = 0, ERROR = 0}
        local function updateCounters()
            local total = counts.PERFECT + counts.PARTIAL + counts.RESTRICTED + counts.ERROR
            scanTabBtns["ALL"].Text = M.fmtStr("All (%d)", total)
            scanTabBtns["PERFECT"].Text = M.fmtStr("✅ Perf (%d)", counts.PERFECT)
            scanTabBtns["PARTIAL"].Text = M.fmtStr("⚡ Part (%d)", counts.PARTIAL)
            scanTabBtns["RESTRICTED"].Text = M.fmtStr("⚠️ Rest (%d)", counts.RESTRICTED)
            scanTabBtns["ERROR"].Text = M.fmtStr("❌ Err (%d)", counts.ERROR)
            scanTabBtns["THREAT"].Text = (#detectedThreats > 0) and M.fmtStr("🚨 Threats (%d)", #detectedThreats) or "🛡️ Threats (0)"
        end

        local function addRow(cat, title, detail, idx, customColor, customBadge)
            if cat ~= "THREAT" then counts[cat] = (counts[cat] or 0) + 1 end
            updateCounters()
            local col = customColor or Theme.Green
            local badge = customBadge or "OPTIMAL"
            if not customColor then
                if cat == "PARTIAL" then col = Theme.Yellow; badge = "PARTIAL"
                elseif cat == "RESTRICTED" then col = Color3.fromRGB(255, 140, 60); badge = "ALERT"
                elseif cat == "ERROR" then col = Theme.Red; badge = "OFFLINE"
                elseif cat == "THREAT" then col = Theme.ThreatRed; badge = "THREAT" end
            end

            local row = UILib.new("Frame", {
                Size = UDim2.new(1, -4, 0, 36),
                BackgroundColor3 = (cat == "THREAT" and col == Theme.ThreatRed) and Color3.fromRGB(48, 12, 22) or Theme.Card,
                BorderSizePixel = 0, LayoutOrder = idx,
                Visible = (activeFilter == "ALL" and (cat ~= "THREAT" or #detectedThreats > 0)) or (activeFilter == cat),
            }, ScanListFrame)
            UILib.corner(row, UDim.new(0, 5)); UILib.stroke(row, col, 1, 0.38)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -96, 0, 14), Position = UDim2.fromOffset(8, 3), BackgroundTransparency = 1,
                Text = title, TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
            }, row)
            UILib.new("TextLabel", {
                Size = UDim2.fromOffset(86, 14), Position = UDim2.new(1, -90, 0, 3), BackgroundTransparency = 1,
                Text = badge, TextColor3 = col, Font = Enum.Font.GothamBold, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Right,
            }, row)
            UILib.new("TextLabel", {
                Size = UDim2.new(1, -16, 0, 14), Position = UDim2.fromOffset(8, 18), BackgroundTransparency = 1,
                Text = "└─ " .. detail, TextColor3 = Theme.Muted, Font = Enum.Font.GothamMedium, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, row)

            table.insert(allScanRows, {cat = cat, frame = row})
            ScanListFrame.CanvasPosition = Vector2.new(0, 9999)
            return row
        end

        local scanSpin, threatJoinConn = true, nil
        local function stopScannerCleanup()
            scanSpin = false
            if threatJoinConn then pcall(function() threatJoinConn:Disconnect() end); threatJoinConn = nil end
            for _, c in ipairs(dragConns) do pcall(function() c:Disconnect() end) end
        end

        local function updateRiskPill()
            local rScore, rTier = ThreatScanner.computeRiskScore(detectedThreats, ThreatScanner.securityAudit)
            if #detectedThreats > 0 or rScore >= 50 then
                RiskPill.Text = M.fmtStr("🚨 RISK %d%% (%s)", rScore, rTier)
                RiskPill.TextColor3 = Theme.ThreatRed
                riskStroke.Color = Theme.ThreatRed
                cardStroke.Color = Theme.ThreatRed
            elseif rScore >= 20 then
                RiskPill.Text = M.fmtStr("⚠️ RISK %d%% (LOW)", rScore)
                RiskPill.TextColor3 = Theme.Yellow
                riskStroke.Color = Theme.Yellow
            else
                RiskPill.Text = M.fmtStr("🛡️ SAFE (%d%%)", rScore)
                RiskPill.TextColor3 = Theme.Green
                riskStroke.Color = Theme.Green
            end
        end

        local function showThreatWarningModal()
            local WarnOverlay = UILib.new("Frame", {
                Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(6, 3, 10), BackgroundTransparency = 0.14, Active = true, ZIndex = 60,
            }, Backdrop)

            local WarnCard = UILib.new("Frame", {
                Size = UDim2.fromOffset(370, 192), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 61,
            }, WarnOverlay)
            UILib.corner(WarnCard, UDim.new(0, 12)); UILib.stroke(WarnCard, Theme.ThreatRed, 2.0)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 14), BackgroundTransparency = 1,
                Text = "are you sure?", TextColor3 = Theme.ThreatRed, Font = Enum.Font.GothamBold, TextSize = 18, ZIndex = 62,
            }, WarnCard)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -28, 0, 76), Position = UDim2.fromOffset(14, 48), BackgroundTransparency = 1,
                Text = "you're gonna get banned if not becarefull\n\ndon't blame me if you get banned and don't drag me into your problem",
                TextColor3 = Theme.Text, Font = Enum.Font.GothamSemibold, TextSize = 11, TextWrapped = true, ZIndex = 62,
            }, WarnCard)

            local ClosedLeftBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(146, 34), Position = UDim2.new(0, 16, 1, -46),
                BackgroundColor3 = Color3.fromRGB(48, 34, 62), Text = "closed", TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 62,
            }, WarnCard)
            UILib.corner(ClosedLeftBtn, UDim.new(0, 7)); UILib.stroke(ClosedLeftBtn, Theme.Stroke, 1.2); UILib.attachPressSpring(ClosedLeftBtn)

            local ProceedRightBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(162, 34), Position = UDim2.new(1, -178, 1, -46),
                BackgroundColor3 = Theme.ThreatRed, Text = "Good Luck gng🥀", TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 62,
            }, WarnCard)
            UILib.corner(ProceedRightBtn, UDim.new(0, 7)); UILib.attachPressSpring(ProceedRightBtn)

            ProceedRightBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                stopScannerCleanup()
                pcall(function() LoadGui:Destroy() end)
                if onProceed then
                    local okP, errP = xpcall(onProceed, debug.traceback)
                    if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                end
            end)

            ClosedLeftBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                WarnCard.Visible = false

                local GoodChoiceCard = UILib.new("Frame", {
                    Size = UDim2.fromOffset(270, 134), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 63,
                }, WarnOverlay)
                UILib.corner(GoodChoiceCard, UDim.new(0, 12)); UILib.stroke(GoodChoiceCard, Theme.Green, 1.8)

                UILib.new("TextLabel", {
                    Size = UDim2.new(1, -20, 0, 54), Position = UDim2.fromOffset(10, 16), BackgroundTransparency = 1,
                    Text = "Good Choice👍", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 18, ZIndex = 64,
                }, GoodChoiceCard)

                local OkBtn = UILib.new("TextButton", {
                    Size = UDim2.fromOffset(130, 34), Position = UDim2.new(0.5, -65, 1, -46),
                    BackgroundColor3 = Theme.Green, Text = "OK", TextColor3 = Color3.fromRGB(10, 18, 14),
                    Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 64,
                }, GoodChoiceCard)
                UILib.corner(OkBtn, UDim.new(0, 7)); UILib.attachPressSpring(OkBtn)

                OkBtn.MouseButton1Click:Connect(function()
                    Core.playMeowSFX()
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onAbort then onAbort() end
                end)
            end)
        end

        task.spawn(function()
            while scanSpin and LoadGui.Parent do
                if #detectedThreats > 0 and threatGlowStroke and threatGlowStroke.Parent then
                    threatGlowStroke.Transparency = 0.10
                    local tBtn = scanTabBtns["THREAT"]
                    if tBtn and activeFilter ~= "THREAT" then
                        tBtn.BackgroundColor3 = Color3.fromRGB(150, 18, 38)
                    end
                end
                task.wait(0.35)
            end
        end)

        local function refreshThreatRows(forceFresh)
            for i = #allScanRows, 1, -1 do
                if allScanRows[i].cat == "THREAT" then
                    pcall(function() allScanRows[i].frame:Destroy() end)
                    table.remove(allScanRows, i)
                end
            end
            safeRowFrame = nil
            local threats, allPlayers = ThreatScanner.auditServerParallel(forceFresh, 1.35)
            detectedThreats = threats
            updateCounters()
            updateRiskPill()
            if #detectedThreats > 0 then
                for ti, tInfo in ipairs(detectedThreats) do
                    addRow("THREAT", M.fmtStr("🚨 %s (@%s) [ID: %d]", tInfo.displayName, tInfo.username, tInfo.userId),
                        table.concat(tInfo.reasons, " | "), 200 + ti, Theme.ThreatRed, tInfo.severity)
                end
            else
                safeRowFrame = addRow("THREAT", M.fmtStr("✅ Server Clean (%d/%d Players Audited)", #allPlayers, #allPlayers),
                    "0 Owners, Admins, Mods, Devs, Staff or Testers detected in this server", 200, Theme.Green, "SAFE")
            end
            applyScanFilter(activeFilter)
            return #allPlayers
        end

        task.spawn(function()
            -- Phase A: Run ALL diagnostics in parallel so nothing blocks the UI!
            local benchUs = 0
            local ping, memMb = 70, 0
            local threatDone, remoteDone, bossDone, secDone = false, false, false, false
            local playerCount = #Players:GetPlayers()

            task.spawn(function()
                local t0 = M.clock()
                local acc = 0
                for k = 1, 35000 do acc += (k % 7) end
                benchUs = M.floor((M.clock() - t0) * 1000000)
                pcall(function() ping = math.round(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
                pcall(function() memMb = M.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
                Telemetry.livePing = ping; Telemetry.rawPing = ping; Telemetry.smoothPing = ping; Telemetry.baselinePing = M.max(30, ping)
            end)
            task.spawn(function()
                pcall(Core.evaluateMuscleScope, true)
                pcall(Remotes.refresh, true)
                remoteDone = true
            end)
            task.spawn(function()
                pcall(ThreatScanner.auditSecuritySurface)
                secDone = true
            end)
            task.spawn(function()
                local rootPos = (Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and Player.Character.HumanoidRootPart.Position) or Vector3.new()
                pcall(Combat.refreshTargets, rootPos, true)
                bossDone = true
            end)
            task.spawn(function()
                playerCount = refreshThreatRows(false)
                threatDone = true
            end)

            -- Wait briefly (max 1.55s) for all parallel workers to finish
            local syncT0 = M.clock()
            while not (remoteDone and bossDone and threatDone and secDone) and (M.clock() - syncT0) < 1.55 do
                task.wait(0.04)
            end
            updateRiskPill()

            threatJoinConn = Players.PlayerAdded:Connect(function(newPlr)
                if not LoadGui.Parent then return end
                task.spawn(function()
                    local t = ThreatScanner.inspectPlayer(newPlr, true)
                    if t and LoadGui.Parent then
                        detectedThreats[#detectedThreats + 1] = t
                        if safeRowFrame then safeRowFrame.Visible = false end
                        addRow("THREAT", M.fmtStr("🚨 %s (@%s) [ID: %d]", t.displayName, t.username, t.userId),
                            table.concat(t.reasons, " | "), 200 + #detectedThreats, Theme.ThreatRed, t.severity)
                        updateRiskPill()
                        applyScanFilter(activeFilter)
                        if ProceedBtn.Active then
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        end
                    end
                end)
            end)

            local scanMs = M.floor((M.clock() - syncT0) * 1000)
            local mRem, rRem = Remotes.muscleList[1], Remotes.rebirthList[1]
            local hasTouch = (firetouchinterest ~= nil)
            local hasConn = (getconnections ~= nil or firesignal ~= nil)
            local hasFiles = (writefile ~= nil and isfile ~= nil)
            local hasPunchTool = (Remotes.findPunchTool() ~= nil)
            local charRig = (Player.Character and Player.Character:FindFirstChildOfClass("Humanoid") and Player.Character:FindFirstChildOfClass("Humanoid").RigType.Name) or "R15"

            local sec = ThreatScanner.securityAudit or {trapRemotes = 0, acScripts = 0, trapNames = {}}
            local riskScore, riskTier = ThreatScanner.computeRiskScore(detectedThreats, sec)
            local trapSummary = (sec.trapRemotes > 0 or sec.acScripts > 0)
                and M.fmtStr("Isolated %d trap remote(s) & %d AC script(s) [%s]", sec.trapRemotes, sec.acScripts, table.concat(sec.trapNames, ", "))
                or "0 honeypot/trap remotes & 0 client AC scripts detected"

            local steps = {
                {"[1/10] Benchmarking VM & Memory Footprint...", "PERFECT", "Executor VM & Memory Profiler", M.fmtStr("%s | %d µs | Audit: %dms | Mem: %dMB", Core.ExecutorName, benchUs, scanMs, memMb)},
                {"[2/10] Auditing Native Executor Bridge...", hasTouch and "PERFECT" or "PARTIAL", "Native Bridge API Matrix", M.fmtStr("touch=%s | conn=%s | fs=%s | Lite Mode", tostring(hasTouch), tostring(hasConn), tostring(hasFiles))},
                {"[3/10] Fingerprinting Universal ML & Copy...", "PERFECT", "Universal ML Copy Engine", M.fmtStr("PlaceId: %d | %s | Profile: %s", game.PlaceId, MuscleScope.label, Remotes.copyProfile)},
                {"[4/10] Scanning Anti-Cheat & Honeypot Traps...", (sec.trapRemotes == 0 and sec.acScripts == 0) and "PERFECT" or "PARTIAL", "Anti-Cheat & Honeypot Surface Audit", trapSummary},
                {"[5/10] Indexing Remote Surface & Guardrails...", mRem and "PERFECT" or "PARTIAL", "Universal Remote Registry (Remote-Only)", M.fmtStr("Audited %d remotes | Muscle=%s | Rebirth=%s | Punch=%d", Remotes.totalRemotesAudited, mRem and mRem.Name or "Dynamic", rRem and rRem.Name or "Dynamic", #Remotes.punchRemotes)},
                {"[6/10] Arming Closed-Loop AI Reps + Popup Shield...", "PERFECT", "AI Reps + Overlord + 4-Layer Popup Shield", hasConn and "0.35s closed-loop ping/FPS optimizer + 4-layer popup shield (remote mute + ring queue)" or "0.35s closed-loop ping/FPS optimizer + native ScreenGui/burst popup shield + ring queue"},
                {"[7/10] Verifying Auto Rebirth (7.00s Free Pace)...", rRem and "PERFECT" or "PARTIAL", "7.00s Auto Rebirth (+1s Delay) + Target", "6s base + 1s delay (7.00s cycle) + instant stop on target"},
                {"[8/10] Calibrating Turbo Auto Punch + Anti-Twist...", (hasTouch and hasPunchTool) and "PERFECT" or "PARTIAL", "Turbo Auto Punch + Anti-Twist Rig", M.fmtStr("PunchTool=%s | 22-24/s cadence | Zero-twist C0/Animator guard", tostring(hasPunchTool))},
                {"[9/10] Mapping Boss Arena & Late Yellow-Ult Evade...", "PERFECT", "Boss Auto-Kill + Late Yellow-Ult Evade", M.fmtStr("%d active boss(es) | Mythic high-back · Yellow Ult <1s dodge · Hop skip", #Combat.bossTargets)},
                {"[10/10] Computing Final Server Risk Score...", (#detectedThreats > 0 or riskScore >= 50) and "RESTRICTED" or "PERFECT", M.fmtStr("Server Risk Engine (%d/100 · %s)", riskScore, riskTier), (#detectedThreats > 0) and M.fmtStr("ALERT: %d Threat(s) in server! Inspect Threats tab", #detectedThreats) or M.fmtStr("Clean Server: 0 Threats across %d player(s) | Rig=%s", playerCount, charRig)},
            }

            local stepWait = 0.072
            for i, st in ipairs(steps) do
                if not LoadGui.Parent then return end
                StatusText.Text = st[1]
                TweenService:Create(BarFill, TweenInfo.new(stepWait * 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(i / #steps, 0, 1, 0)}):Play()
                addRow(st[2], st[3], st[4], i)
                local scorePct = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / M.max(1, i)) * 100)
                MetricLabel.Text = M.fmtStr("VM: %s | Ping: %dms | Mem: %dMB | Risk: %d%% | Score: %d%%",
                    Core.ExecutorName, ping, memMb, riskScore, scorePct)
                task.wait(stepWait)
            end

            local finalScore = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / #steps) * 100)
            MetricLabel.Text = M.fmtStr("VM: %s | Ping: %dms | Mem: %dMB | Risk: %d%% | Score: %d%%",
                Core.ExecutorName, ping, memMb, riskScore, finalScore)

            if #detectedThreats > 0 then
                StatusText.Text = M.fmtStr("🚨 [AI-v5 THREAT] Risk %d/100 (%s) — %d Staff/Creator Flag(s)!", riskScore, riskTier, #detectedThreats)
                StatusText.TextColor3 = Theme.ThreatRed
                SummaryLabel.Text = M.fmtStr("⚠️ Risk %d/100 (%d Threat(s)). Check Threats tab before launching.", riskScore, #detectedThreats)
                SummaryLabel.TextColor3 = Theme.ThreatRed
                ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                proceedStroke.Color = Theme.Yellow
            else
                StatusText.Text = M.fmtStr("[AI-v5 READY] ✅ %d Optimal | ⚡ %d Partial | Risk %d%% | Score %d%%", counts.PERFECT, counts.PARTIAL, riskScore, finalScore)
                StatusText.TextColor3 = Theme.Green
                SummaryLabel.Text = M.fmtStr("10/10 Lite AI checks passed (Risk %d/100 %s). Tap LAUNCH HUB.", riskScore, riskTier)
                SummaryLabel.TextColor3 = Theme.CyberCyan
                ProceedBtn.Text = "🌸 LAUNCH HUB"
                ProceedBtn.BackgroundColor3 = Theme.TabPill
                proceedStroke.Color = Theme.CyberCyan
            end

            ProceedBtn.Active = true; ProceedBtn.AutoButtonColor = true; ProceedBtn.TextColor3 = Theme.Text
            RescanBtn.Active = true; RescanBtn.AutoButtonColor = true

            local rescanning = false
            RescanBtn.MouseButton1Click:Connect(function()
                if rescanning or not LoadGui.Parent then return end
                rescanning = true
                Core.playMeowSFX()
                RescanBtn.Text = "⏳ ..."
                StatusText.Text = "[AI-v5] Deep re-scanning players & anti-cheat traps..."
                StatusText.TextColor3 = Theme.CyberCyan
                task.spawn(function()
                    pcall(Remotes.refresh, true)
                    pcall(ThreatScanner.auditSecuritySurface)
                    local nPlr = refreshThreatRows(true)
                    if LoadGui.Parent then
                        if #detectedThreats > 0 then
                            StatusText.Text = M.fmtStr("🚨 [RE-SCAN] %d Threat(s) found across %d player(s)!", #detectedThreats, nPlr)
                            StatusText.TextColor3 = Theme.ThreatRed
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        else
                            StatusText.Text = M.fmtStr("✅ [RE-SCAN CLEAN] 0 Threats across %d player(s) | %d Remotes", nPlr, Remotes.totalRemotesAudited)
                            StatusText.TextColor3 = Theme.Green
                            ProceedBtn.Text = "🌸 LAUNCH HUB"
                            ProceedBtn.BackgroundColor3 = Theme.TabPill
                            proceedStroke.Color = Theme.CyberCyan
                        end
                        RescanBtn.Text = "🔄 Re-Scan"
                    end
                    rescanning = false
                end)
            end)

            local proceeded = false
            ProceedBtn.MouseButton1Click:Connect(function()
                if proceeded then return end
                proceeded = true
                Core.playMeowSFX()
                if #detectedThreats > 0 then
                    showThreatWarningModal()
                else
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onProceed then
                        local okP, errP = xpcall(onProceed, debug.traceback)
                        if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                    end
                end
            end)
        end)
    end
end

----------------------------------------------------------------
-- Modular Per-Tab UI Builders (Isolates Compiler Protos & Prevents Blank UI)
----------------------------------------------------------------
local UIBuilders = {}
do
    function UIBuilders.Strength(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle, createNumberInput =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle, ctx.createNumberInput
        local nextOrder = ctx.nextOrder

        UI.strStatus  = createStatusLabel(P, "Status: Inactive | reps/sec: 0", Theme.Red, true, 10)
        UI.strRuntime = createStatusLabel(P, "Runtime: 0d 0h 0m 0s", Theme.Text, false, 9)
        UI.strValLine = createStatusLabel(P, "Strength: 0 | Gained: 0", Theme.Text, false, 9)
        UI.durValLine = createStatusLabel(P, "Durability: 0 | Gained: 0", Theme.Text, false, 9)
        UI.strAvgLine = createStatusLabel(P, "Str Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y", Theme.Text, false, 8)
        UI.durAvgLine = createStatusLabel(P, "Dura Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y", Theme.Text, false, 8)
        createSmallBtn(P, "Reset Calcs", Theme.Red, Telemetry.resetStrength)
        UI.recSpeedLabel = createStatusLabel(P, "Mode: Default (468/s) | Anti-Lag: ON | Ping Guard: ON (<300ms Instant Resume)", Theme.CyberCyan, false, 9)
        ctx.createDivider(P)

        local OVERLORD_MODES = {
            {name = "Default",      label = "Default (468/s)",      rate = 468},
            {name = "Ultra",        label = "Ultra (1K/s)",         rate = 1000},
            {name = "Ultra Plus",   label = "Ultra Plus (2K/s)",    rate = 2000},
            {name = "Overlord",     label = "Overlord (4K/s)",      rate = 4000},
            {name = "Overlord Max", label = "Overlord Max (8K/s)",  rate = 8000},
            {name = "Custom",       label = "Custom (Typed)",       rate = nil},
        }
        local REP_GROUP = {"AutoRep", "AIFastRep", "FastRep"}
        local function onRepChanged()
            Runtime.SessionTokens.rep += 1
            Core.forceKillAllRepWorkers()
            local anyRep = Config.AutoRep or Config.AIFastRep or Config.FastRep
            Runtime.RepGateOpen = anyRep
            Perf.syncRepPopupShield()
            if anyRep then
                if Config.RepAntiLag then task.defer(Perf.sweepRepPopups) end
                local rem = Remotes.getPrimaryMuscle()
                if rem and rem.Parent then
                    local variant = Remotes.argVariants[Remotes.variantByRemote[rem] or 1]
                    local nArg = variant and #variant or 0
                    if rem:IsA("RemoteFunction") then
                        if nArg == 0 then task.spawn(pcall, rem.InvokeServer, rem)
                        elseif nArg == 1 then task.spawn(pcall, rem.InvokeServer, rem, variant[1])
                        else task.spawn(pcall, rem.InvokeServer, rem, variant[1], variant[2]) end
                    else
                        if nArg == 0 then pcall(rem.FireServer, rem)
                        elseif nArg == 1 then pcall(rem.FireServer, rem, variant[1])
                        else pcall(rem.FireServer, rem, variant[1], variant[2]) end
                    end
                    Telemetry.recordEvent(Telemetry.repTracker, 1)
                end
                task.defer(Remotes.refresh, false)
            else
                Telemetry.repTracker = Telemetry.newTracker()
                if UI.strStatus then UI.strStatus.Text = "Status: Inactive | reps/sec: 0"; UI.strStatus.TextColor3 = Theme.Red end
            end
        end

        createToggle(P, "Strength", "Auto Reps", "AutoRep", REP_GROUP, onRepChanged)
        createToggle(P, "Strength", "AI Auto Fast Reps", "AIFastRep", REP_GROUP, onRepChanged)
        createToggle(P, "Strength", "Fast Reps", "FastRep", REP_GROUP, onRepChanged)

        local overlordOpen = false
        local OverlordToggleBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0,
            Text = "⚡ Overlord Mode: Default (468/s)  v", TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(OverlordToggleBtn, UDim.new(0, 7))
        UILib.stroke(OverlordToggleBtn, Theme.CyberCyan, 1, 0.45)
        UILib.attachPressSpring(OverlordToggleBtn)

        local OverlordGridFrame = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 96),
            BackgroundColor3 = Theme.BgGlass, BackgroundTransparency = 0,
            BorderSizePixel = 0, Visible = false, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(OverlordGridFrame, UDim.new(0, 7)); UILib.stroke(OverlordGridFrame, Theme.CyberCyan, 1, 0.45)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, OverlordGridFrame)
        UILib.new("UIGridLayout", {
            CellSize = UDim2.new(0.5, -3, 0, 25),
            CellPadding = UDim2.fromOffset(5, 5),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, OverlordGridFrame)

        local overlordChoiceBtns = {}
        local programmaticSpeedEdit = false
        local function refreshOverlordUI()
            local curName = tostring(Config.RepBurstMode or "Default")
            local dispLabel = curName
            for _, opt in ipairs(OVERLORD_MODES) do
                if opt.name == curName then
                    dispLabel = (opt.name == "Custom")
                        and M.fmtStr("Custom (%s/s)", (Config.RepLimiterOpen or Config.RepSpeed == M.huge) and "Inf" or Core.fmtCompact(Config.RepSpeed))
                        or opt.label
                    break
                end
            end
            OverlordToggleBtn.Text = M.fmtStr("⚡ Overlord Mode: %s  %s", dispLabel, overlordOpen and "^" or "v")
            for modeName, b in pairs(overlordChoiceBtns) do
                local isSel = (modeName == curName)
                b.BackgroundColor3 = isSel and Theme.TabPill or Color3.fromRGB(36, 24, 54)
                b.TextColor3 = isSel and Theme.Text or Theme.Muted
            end
        end
        UI.refreshOverlordUI = refreshOverlordUI

        for idx, opt in ipairs(OVERLORD_MODES) do
            local btn = UILib.new("TextButton", {
                BackgroundColor3 = (opt.name == Config.RepBurstMode) and Theme.TabPill or Color3.fromRGB(36, 24, 54),
                Text = opt.label, TextColor3 = (opt.name == Config.RepBurstMode) and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold, TextSize = 9, LayoutOrder = idx, ZIndex = 5,
            }, OverlordGridFrame)
            UILib.corner(btn, UDim.new(0, 5)); UILib.attachPressSpring(btn)
            overlordChoiceBtns[opt.name] = btn
            btn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                Config.RepBurstMode = opt.name
                if opt.rate then
                    Config.RepLimiterOpen = false
                    Config.RepSpeed = opt.rate
                    if UI.repSpeedInput then
                        programmaticSpeedEdit = true
                        UI.repSpeedInput.Text = tostring(opt.rate)
                        UI.repSpeedInput.TextColor3 = Theme.CyberCyan
                        task.defer(function() programmaticSpeedEdit = false end)
                    end
                elseif UI.repSpeedInput then
                    local parsed = Core.parseSmartInput(UI.repSpeedInput.Text)
                    if parsed.opensLimit then
                        Config.RepLimiterOpen = true
                        Config.RepSpeed = M.huge
                    elseif parsed.isPercent and parsed.pct > 0 then
                        Config.RepLimiterOpen = false
                        Config.RepSpeed = M.max(1, M.floor((parsed.pct / 100) * 1000000))
                    elseif parsed.num and not parsed.isNaN and parsed.num >= 1 then
                        Config.RepLimiterOpen = false
                        Config.RepSpeed = M.max(1, M.floor(parsed.num))
                    end
                end
                overlordOpen = false
                OverlordGridFrame.Visible = false
                refreshOverlordUI()
                Runtime.SessionTokens.rep += 1; Core.forceKillAllRepWorkers()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
            end)
        end

        OverlordToggleBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            overlordOpen = not overlordOpen
            OverlordGridFrame.Visible = overlordOpen
            refreshOverlordUI()
        end)

        createToggle(P, "Strength", "Anti-Lag Popups & VFX Shield", "RepAntiLag", nil, function(on)
            Perf.syncRepPopupShield()
            if on then task.defer(Perf.sweepRepPopups) end
        end)
        createToggle(P, "Strength", "🛡️ Ping Protection (<300ms Resume)", "RepPingGuard", nil, function()
            Runtime.SessionTokens.rep += 1
            Core.forceKillAllRepWorkers()
            Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
        end)

        local function applyTypedRepSpeed(rawText, isFinalCommit)
            local normText = tostring(rawText or ""):gsub("%s*%[[Ii][Nn][Ff]%]", "")
            local parsed = Core.parseSmartInput(normText)
            if parsed.opensLimit then
                Config.RepBurstMode = "Custom"
                Config.RepLimiterOpen = true
                Config.RepSpeed = M.huge
                refreshOverlordUI()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
                return parsed.isPercent and "100% [Inf]" or "Inf"
            elseif parsed.isPercent and parsed.pct > 0 then
                Config.RepBurstMode = "Custom"
                Config.RepLimiterOpen = false
                local scaled = M.max(1, M.floor((parsed.pct / 100) * 1000000))
                Config.RepSpeed = scaled
                refreshOverlordUI()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
                local pctStr = M.fmtStr("%.4f", parsed.pct):gsub("0+$", ""):gsub("%.$", "")
                if pctStr == "" or pctStr == "0" then return Core.fmtCompact(scaled) end
                return M.fmtStr("%s%% (%s)", pctStr, Core.fmtCompact(scaled))
            elseif parsed.num and not parsed.isNaN and parsed.num >= 1 then
                local n = M.max(1, M.floor(parsed.num))
                Config.RepLimiterOpen = false
                Config.RepSpeed = n
                local matchedMode = "Custom"
                for _, opt in ipairs(OVERLORD_MODES) do
                    if opt.rate and opt.rate == n then matchedMode = opt.name; break end
                end
                Config.RepBurstMode = matchedMode
                refreshOverlordUI()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
                return (n >= 10000000) and Core.fmt(n) or tostring(n)
            elseif isFinalCommit then
                Config.RepLimiterOpen = false
                Config.RepSpeed = 468
                Config.RepBurstMode = "Default"
                refreshOverlordUI()
                return "468"
            end
            return nil
        end

        UI.repSpeedInput = createNumberInput(P, "Set Rep Speed", "RepSpeed", 1, nil, true, function()
            Runtime.SessionTokens.rep += 1; Core.forceKillAllRepWorkers()
            Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
        end, false, function(valOrParsed)
            if type(valOrParsed) == "number" then
                if Config.RepLimiterOpen or valOrParsed == M.huge then return "Inf" end
                return (valOrParsed >= 10000000) and Core.fmt(valOrParsed) or tostring(M.floor(valOrParsed))
            end
            programmaticSpeedEdit = true
            local formatted = applyTypedRepSpeed(UI.repSpeedInput and UI.repSpeedInput.Text or "468", true) or "468"
            if UI.repSpeedInput then UI.repSpeedInput.TextColor3 = Theme.CyberCyan end
            task.defer(function() programmaticSpeedEdit = false end)
            return formatted
        end)

        UI.repSpeedInput:GetPropertyChangedSignal("Text"):Connect(function()
            if programmaticSpeedEdit then return end
            local txt = UI.repSpeedInput.Text or ""
            local parsed = Core.parseSmartInput(txt)
            local valid = parsed.opensLimit or (parsed.isPercent and parsed.pct > 0) or (parsed.num and not parsed.isNaN and parsed.num >= 1)
            UI.repSpeedInput.TextColor3 = valid and Theme.CyberCyan or Theme.Yellow
            if valid then
                applyTypedRepSpeed(txt, false)
            end
        end)
        refreshOverlordUI()
    end

    function UIBuilders.Rebirth(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle, createNumberInput =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle, ctx.createNumberInput
        UI.rebStatus     = createStatusLabel(P, "Status: Inactive", Theme.Red, true, 10)
        UI.rebRuntime    = createStatusLabel(P, "Runtime: 0d 0h 0m 0s", Theme.Text, false, 9)
        UI.rebValLine    = createStatusLabel(P, "Rebirths: 0 | Gained: 0 (+0/reb)", Theme.Text, false, 9)
        UI.rebTargetLine = createStatusLabel(P, "Rebirth Target: OFF", Theme.Muted, false, 9)
        UI.rebProgLine   = createStatusLabel(P, "Next Rebirth: 0% (0 / 25K Str) | ETA: --", Theme.CyberCyan, false, 8)
        UI.rebAvgLine    = createStatusLabel(P, "Average: --/7s | --/h | --/d | --/w | --/mo | --/y", Theme.Text, false, 8)
        createSmallBtn(P, "Reset Calcs", Theme.Red, Telemetry.resetRebirth)
        ctx.createDivider(P)
        createToggle(P, "Rebirth", "Auto Rebirth", "AutoRebirth", nil, function(state)
            Runtime.SessionTokens.reb += 1
            Telemetry.rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN
            if state and Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true) then
                return
            end
            task.defer(Remotes.refresh, false)
        end)
        createToggle(P, "Rebirth", "Threshold Guard", "SmartRebirthGuard", nil, nil)
        createToggle(P, "Rebirth", "Target Rebirth", "RebirthTargetEnabled", nil, function(state)
            if state then
                Telemetry.gamepassAutoRebDisabled = false
                Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
            else
                Telemetry.rebTargetReached = false
                Telemetry.gamepassAutoRebDisabled = false
            end
        end)

        local programmaticTargetEdit = false
        local function formatRebTarget(n)
            if n == M.huge then return "Inf" end
            n = M.max(0, tonumber(n) or 0)
            if n >= 1e7 then return Core.fmt(n) end
            return tostring(M.floor(n))
        end
        local function applyTypedRebTarget(rawText, isFinalCommit)
            local parsed = Core.parseSmartInput(rawText)
            if parsed.isInf then
                Config.RebirthTargetValue = M.huge
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
                end
                return "Inf"
            elseif not parsed.invalid and not parsed.isNaN and parsed.num ~= nil and parsed.num >= 0 then
                local n = (parsed.num < 1e15) and M.floor(parsed.num) or parsed.num
                Config.RebirthTargetValue = M.max(0, n)
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
                end
                return formatRebTarget(Config.RebirthTargetValue)
            elseif isFinalCommit then
                Config.RebirthTargetValue = 0
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
                end
                return "0"
            end
            return nil
        end

        UI.rebTargetInput = createNumberInput(P, "Rebirth Target", "RebirthTargetValue", 0, nil, true, function()
            if Config.RebirthTargetEnabled then
                Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
            end
        end, false, function(valOrParsed)
            if type(valOrParsed) == "number" then
                return formatRebTarget(valOrParsed)
            end
            programmaticTargetEdit = true
            local formatted = applyTypedRebTarget(UI.rebTargetInput and UI.rebTargetInput.Text or "0", true) or "0"
            if UI.rebTargetInput then UI.rebTargetInput.TextColor3 = Theme.CyberCyan end
            task.defer(function() programmaticTargetEdit = false end)
            return formatted
        end)

        UI.rebTargetInput:GetPropertyChangedSignal("Text"):Connect(function()
            if programmaticTargetEdit then return end
            local txt = UI.rebTargetInput.Text or ""
            local parsed = Core.parseSmartInput(txt)
            local valid = parsed.isInf or (not parsed.invalid and not parsed.isNaN and parsed.num ~= nil and parsed.num >= 0)
            UI.rebTargetInput.TextColor3 = valid and Theme.CyberCyan or Theme.Yellow
            if valid then
                applyTypedRebTarget(txt, false)
            end
        end)
    end

    function UIBuilders.Punch(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle
        UI.punStatus  = createStatusLabel(P, "Status: Inactive", Theme.Red, true, 10)
        UI.punRuntime = createStatusLabel(P, "Runtime: 0d 0h 0m 0s", Theme.Text, false, 9)
        UI.punValLine = createStatusLabel(P, "Punches: 0 | Rate: 0/s", Theme.Text, false, 9)
        createSmallBtn(P, "Reset Calcs", Theme.Red, Telemetry.resetPunch)
        ctx.createDivider(P)

        local function onPunchChanged()
            Runtime.SessionTokens.pun += 1
            if Config.AutoPunch then
                Combat.lastTargetScan = -100
            else
                Telemetry.punchTracker = Telemetry.newTracker()
                for _, tr in ipairs(Combat.tracks) do pcall(function() if tr.IsPlaying then tr:Stop(0.05) end end) end
                Combat.restoreJoints()
            end
        end

        createToggle(P, "Punch", "Auto Punch", "AutoPunch", nil, onPunchChanged)
        createToggle(P, "Punch", "Freeze Character", "FreezeCharacter", nil, function(on)
            CharPhysics.applyFreeze(on)
        end)
    end

    function UIBuilders.Boss(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle, nextOrder =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle, ctx.nextOrder

        UI.bossStatusLine  = createStatusLabel(P, "Action: Inactive", Theme.Red, true, 10)
        UI.bossSpawnedLine = createStatusLabel(P, "Spawned: Scanning... | HP: --", Theme.Text, false, 9)
        UI.bossSpawnedLine.TextWrapped = true
        UI.bossSpawnedLine.AutomaticSize = Enum.AutomaticSize.Y
        UI.bossSpawnedLine.Size = UDim2.new(1, -4, 0, 14)
        UI.bossDamageLine  = createStatusLabel(P, "Boss Damage: 0 | DPS: 0/s | Target: Common Boss", Theme.CyberCyan, false, 8)
        UI.bossDamageLine.TextWrapped = false
        UI.bossDamageLine.TextTruncate = Enum.TextTruncate.AtEnd
        UI.bossChargeLine  = createStatusLabel(P, "Charge Tracker: Watching... | Skills: 0 · Ults: 0", Theme.Yellow, false, 9)
        UI.bossKillsLine   = createStatusLabel(P, "Bosses Killed: 0", Theme.SakuraSoft, false, 9)
        createSmallBtn(P, "Reset Calcs", Theme.Red, BossEngine.resetStats)
        ctx.createDivider(P)

        local selectorOpen = true
        local SelectorToggleBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0,
            Text = "🎯 Select Boss: " .. Config.SelectedBoss .. "  ^", TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(SelectorToggleBtn, UDim.new(0, 7))
        UILib.stroke(SelectorToggleBtn, Theme.SakuraPink, 1, 0.45)
        UILib.attachPressSpring(SelectorToggleBtn)

        local SelectorGridFrame = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.BgGlass, BackgroundTransparency = 0,
            BorderSizePixel = 0, Visible = true, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(SelectorGridFrame, UDim.new(0, 7)); UILib.stroke(SelectorGridFrame, Theme.SakuraPink, 1, 0.45)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, SelectorGridFrame)
        UILib.new("UIGridLayout", {
            CellSize = UDim2.new(0.5, -3, 0, 26),
            CellPadding = UDim2.fromOffset(5, 5),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, SelectorGridFrame)

        local bossChoiceBtns = {}
        local function refreshBossChoiceHighlights()
            SelectorToggleBtn.Text = M.fmtStr("🎯 Select Boss: %s  %s", Config.SelectedBoss, selectorOpen and "^" or "v")
            for label, b in pairs(bossChoiceBtns) do
                local isSel = (label == Config.SelectedBoss)
                b.BackgroundColor3 = isSel and Theme.TabPill or Color3.fromRGB(36, 24, 54)
                b.TextColor3 = isSel and Theme.Text or Theme.Muted
            end
        end

        for idx, opt in ipairs(BossEngine.OPTIONS) do
            local btn = UILib.new("TextButton", {
                BackgroundColor3 = (opt.label == Config.SelectedBoss) and Theme.TabPill or Color3.fromRGB(36, 24, 54),
                Text = opt.label, TextColor3 = (opt.label == Config.SelectedBoss) and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold, TextSize = 9, LayoutOrder = idx, ZIndex = 5,
            }, SelectorGridFrame)
            UILib.corner(btn, UDim.new(0, 5)); UILib.attachPressSpring(btn)
            bossChoiceBtns[opt.label] = btn
            btn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                Config.SelectedBoss = opt.label
                BossEngine.lastTrackedBossModel = nil
                BossEngine.prevEngagedModel = nil
                BossEngine.prevEngagedHP = nil
                BossEngine.evadingAOE = false
                BossEngine.evadeHoldCF = nil
                BossEngine.evadeUntil = 0
                BossEngine.aoeFlagUntil = 0
                BossEngine.postAttackHoldUntil = 0
                BossEngine.tweenStartPos = nil
                BossEngine.hasLandedOnHead = false
                Combat.lastTargetScan = -100
                refreshBossChoiceHighlights()
            end)
        end

        SelectorToggleBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            selectorOpen = not selectorOpen
            SelectorGridFrame.Visible = selectorOpen
            refreshBossChoiceHighlights()
        end)

        createToggle(P, "Boss", "Auto Kill Boss", "AutoKillBoss", nil, function(on)
            Runtime.SessionTokens.boss += 1
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.evadeMinUntil = 0
            BossEngine.reDodgeLockUntil = 0
            BossEngine.smoothHoverY = nil
            BossEngine.arenaCenter = nil
            BossEngine.arenaFloorY = nil
            BossEngine.isCharging = false
            BossEngine.chargePct = 0
            BossEngine.chargeRemSec = 0
            BossEngine.chargeSigKey = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.evadeUntil = 0
            BossEngine.aoeFlagUntil = 0
            BossEngine.postAttackHoldUntil = 0
            BossEngine.wasTelegraphActive = false
            BossEngine.wasImmediateHazard = false
            BossEngine.lastAtkImpact = nil
            BossEngine.lastSafeDist = 380
            BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"})
            if on then
                Combat.lastTargetScan = -100
            else
                BossEngine.statusText = "Action: Inactive"
                BossEngine.lastSafeSpot = nil
                BossEngine.currentBossModel = nil
                BossEngine.currentBossHum = nil
                BossEngine.currentTargetObj = nil
                BossEngine.prevEngagedModel = nil
                BossEngine.prevEngagedHP = nil
                BossEngine.hasLandedOnHead = false
                BossEngine.restoreNoClip()
                BossEngine.returnToOrigin()
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
                end
                Combat.restoreJoints()
            end
        end)
    end

    function UIBuilders.Settings(P, ctx, onRefresh, onKill)
        local UI, createStatusLabel, createToggle, nextOrder =
            ctx.UI, ctx.createStatusLabel, ctx.createToggle, ctx.nextOrder
        UI.setCopyLabel = createStatusLabel(P, "Copy Target: " .. Remotes.copyProfile, Theme.CyberCyan, false, 9)
        UI.setAfkLabel  = createStatusLabel(P, Config.AntiAFK and "Anti-AFK: ACTIVE (Protected · 0 kicks blocked)" or "Anti-AFK: OFF (Idle kick unprotected)", Config.AntiAFK and Theme.Green or Theme.Yellow, true, 9)
        ctx.createDivider(P)

        createToggle(P, "Settings", "🛡️ Anti-AFK", "AntiAFK", nil, function(on)
            if UI.setAfkLabel then
                UI.setAfkLabel.Text = on
                    and M.fmtStr("Anti-AFK: ACTIVE (Protected · %d kicks blocked)", Runtime.antiAfkBlocked)
                    or "Anti-AFK: OFF (Idle kick unprotected)"
                UI.setAfkLabel.TextColor3 = on and Theme.Green or Theme.Yellow
            end
        end)

        local realName = (Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name
        local drawerOpen = false
        local HideBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0,
            Text = Config.HideNameEnabled and ("🎭 Hide Name: " .. Config.HideNameAlias .. "  v") or "🎭 Hide Name  v",
            TextColor3 = Config.HideNameEnabled and Theme.SakuraPink or Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(HideBtn, UDim.new(0, 7))
        local hideStroke = UILib.stroke(HideBtn, Config.HideNameEnabled and Theme.SakuraPink or Theme.Stroke, 1.15, Config.HideNameEnabled and 0.12 or 0.28)
        UILib.attachPressSpring(HideBtn)

        local Drawer = UILib.new("Frame", {Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.BgGlass, BackgroundTransparency = 0, BorderSizePixel = 0, Visible = false, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(Drawer, UDim.new(0, 6)); UILib.stroke(Drawer, Theme.SakuraPink, 1, 0.45)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center}, Drawer)
        UILib.new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, Drawer)

        local BtnEn = UILib.new("TextButton", {Size = UDim2.new(0.32, -2, 0, 20), BackgroundColor3 = Color3.fromRGB(48, 28, 74), Text = "ANONYMOUS", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5}, Drawer)
        UILib.corner(BtnEn, UDim.new(0, 5)); UILib.attachPressSpring(BtnEn)
        local BtnJp = UILib.new("TextButton", {Size = UDim2.new(0.32, -2, 0, 20), BackgroundColor3 = Color3.fromRGB(48, 28, 74), Text = "アノニマス", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5}, Drawer)
        UILib.corner(BtnJp, UDim.new(0, 5)); UILib.attachPressSpring(BtnJp)
        local BtnReal = UILib.new("TextButton", {Size = UDim2.new(0.36, -2, 0, 20), BackgroundColor3 = Color3.fromRGB(28, 52, 64), Text = realName, TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5}, Drawer)
        UILib.corner(BtnReal, UDim.new(0, 5)); UILib.attachPressSpring(BtnReal)

        local function refreshHideUi()
            hideStroke.Color = Config.HideNameEnabled and Theme.SakuraPink or Theme.Stroke
            hideStroke.Transparency = Config.HideNameEnabled and 0.12 or 0.28
            if Config.HideNameEnabled then
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s  %s", Config.HideNameAlias, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.SakuraPink
                BtnEn.BackgroundColor3 = (Config.HideNameAlias == "ANONYMOUS") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnJp.BackgroundColor3 = (Config.HideNameAlias == "アノニマス") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnReal.BackgroundColor3 = Color3.fromRGB(28, 52, 64)
            else
                HideBtn.Text = M.fmtStr("🎭 Hide Name  %s", drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.Text
                BtnEn.BackgroundColor3 = Color3.fromRGB(48, 28, 74); BtnJp.BackgroundColor3 = Color3.fromRGB(48, 28, 74); BtnReal.BackgroundColor3 = Theme.TabPill
            end
        end
        HideBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); drawerOpen = not drawerOpen; Drawer.Visible = drawerOpen; refreshHideUi() end)
        BtnEn.MouseButton1Click:Connect(function() Core.playMeowSFX(); Config.HideNameEnabled = true; Config.HideNameAlias = "ANONYMOUS"; refreshHideUi(); Visuals.refreshHideNames() end)
        BtnJp.MouseButton1Click:Connect(function() Core.playMeowSFX(); Config.HideNameEnabled = true; Config.HideNameAlias = "アノニマス"; refreshHideUi(); Visuals.refreshHideNames() end)
        BtnReal.MouseButton1Click:Connect(function() Core.playMeowSFX(); Config.HideNameEnabled = false; Visuals.restoreHiddenNames(); refreshHideUi() end)

        local RefreshBtn = UILib.new("TextButton", {Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Color3.fromRGB(48, 28, 74), Text = "🔄 Refresh Script", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(RefreshBtn, UDim.new(0, 7)); UILib.stroke(RefreshBtn, Theme.CyberCyan, 1.1, 0.20); UILib.attachPressSpring(RefreshBtn)

        local KillBtn = UILib.new("TextButton", {Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Red, Text = "💀 Kill Switch", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(KillBtn, UDim.new(0, 7)); UILib.stroke(KillBtn, Theme.Red, 1.1, 0.25); UILib.attachPressSpring(KillBtn)

        UI.KillConfirmTab = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(9, 7, 15), BackgroundTransparency = 0.05, Visible = false, Active = true, ZIndex = 50}, UI.Main)
        UILib.corner(UI.KillConfirmTab, UDim.new(0, 12))
        local ConfirmCard = UILib.new("Frame", {Size = UDim2.fromOffset(278, 146), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 51}, UI.KillConfirmTab)
        UILib.corner(ConfirmCard, UDim.new(0, 10)); UILib.stroke(ConfirmCard, Theme.SakuraPink, 1.8)
        UILib.new("TextLabel", {Size = UDim2.new(1, -16, 0, 60), Position = UDim2.fromOffset(8, 12), BackgroundTransparency = 1, Text = "are you sure?😭", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 19, ZIndex = 52}, ConfirmCard)

        local NoBtn = UILib.new("TextButton", {Size = UDim2.fromOffset(112, 34), Position = UDim2.new(0, 14, 1, -44), BackgroundColor3 = Theme.Card, Text = "no🙂‍↔️", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 52}, ConfirmCard)
        UILib.corner(NoBtn, UDim.new(0, 7)); UILib.stroke(NoBtn, Theme.Stroke, 1.2); UILib.attachPressSpring(NoBtn)
        local YesBtn = UILib.new("TextButton", {Size = UDim2.fromOffset(112, 34), Position = UDim2.new(1, -126, 1, -44), BackgroundColor3 = Theme.Red, Text = "yes🙂‍↕️", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 52}, ConfirmCard)
        UILib.corner(YesBtn, UDim.new(0, 7)); UILib.attachPressSpring(YesBtn)

        RefreshBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); task.spawn(onRefresh) end)
        KillBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.KillConfirmTab.Visible = true end)
        NoBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.KillConfirmTab.Visible = false end)
        YesBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.KillConfirmTab.Visible = false; task.spawn(onKill) end)
    end
end

----------------------------------------------------------------
-- Main 5-Tab Free Yui Hub UI (Clean Flat Lite Design — No RGB)
----------------------------------------------------------------
local function buildUI(onRefresh, onKill)
    Runtime.UI = {}; Runtime.Setters = {}; Runtime.Pages = {}; Runtime.TabButtons = {}
    local UI, Setters, Pages, TabButtons = Runtime.UI, Runtime.Setters, Runtime.Pages, Runtime.TabButtons
    local myGen = Runtime.Gen

    local TabNames = {"Strength", "Rebirth", "Punch", "Boss", "Settings"}
    local ActiveTabPill, TabBtnHolder = UILib.createMainChrome(UI, myGen, 468, 336, 34)
    local switchTab = UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)

    local orderIdx = 0
    local function nextOrder() orderIdx += 1; return orderIdx end
    local createStatusLabel, createSmallBtn, createToggle, createNumberInput, createDivider = UILib.createControlFactory(Setters, nextOrder)

    switchTab("Strength")
    local ctx = {
        UI = UI,
        Setters = Setters,
        nextOrder = nextOrder,
        createStatusLabel = createStatusLabel,
        createSmallBtn = createSmallBtn,
        createToggle = createToggle,
        createNumberInput = createNumberInput,
        createDivider = createDivider,
    }
    for _, spec in ipairs({
        {"Strength", UIBuilders.Strength},
        {"Rebirth", UIBuilders.Rebirth},
        {"Punch", UIBuilders.Punch},
        {"Boss", UIBuilders.Boss},
        {"Settings", UIBuilders.Settings},
    }) do
        local tName, builderFn = spec[1], spec[2]
        local okTab, errTab = xpcall(function()
            builderFn(Pages[tName], ctx, onRefresh, onKill)
        end, debug.traceback)
        if not okTab then
            warn("[YuiHub] Tab build error (" .. tName .. "): " .. tostring(errTab))
            local firstLine = tostring(errTab or "unknown error"):match("^[^\r\n]+") or "unknown error"
            local okLbl, errLbl = pcall(createStatusLabel, Pages[tName], "Tab recovery (" .. tName .. "): " .. firstLine:sub(1, 160), Theme.Red, true, 9)
            if okLbl and errLbl then
                errLbl.TextWrapped = true
                errLbl.AutomaticSize = Enum.AutomaticSize.Y
                errLbl.TextYAlignment = Enum.TextYAlignment.Top
                errLbl.ClipsDescendants = true
                errLbl.Size = UDim2.new(1, -4, 0, 15)
            end
        end
    end

end

----------------------------------------------------------------
-- High-Precision Zero-Lag Execution Loops
----------------------------------------------------------------
local function startLoops()
    local myGen = Runtime.Gen
    Telemetry.clearCache()
    Core.evaluateMuscleScope(true)
    Telemetry.resetStrength()
    Telemetry.resetRebirth()
    Telemetry.resetPunch()

    local connectedRebObj = nil
    local function attachRebirthListener()
        local rebObj = Telemetry.resolveStat("Rebirths")
        if rebObj and rebObj ~= connectedRebObj then
            connectedRebObj = rebObj
            local initVal = tonumber(rebObj.Value) or 0
            Telemetry.lastKnownRebirthCount = initVal
            if Telemetry.baseReb == nil and initVal > 0 then Telemetry.baseReb = initVal end
            Core.track(rebObj.Changed:Connect(function(newVal)
                local num = tonumber(newVal) or 0
                if Telemetry.lastKnownRebirthCount ~= nil and num > Telemetry.lastKnownRebirthCount then
                    local now = M.clock()
                    local gained = num - Telemetry.lastKnownRebirthCount
                    if Telemetry.lastConfirmedRebirthTime > 0 then
                        local measured = now - Telemetry.lastConfirmedRebirthTime
                        Telemetry.rebCycleDuration = (measured >= 6.5 and measured <= 8.0) and measured or LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                    else
                        Telemetry.rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                    end
                    Telemetry.lastRebGainPerCycle = gained
                    Telemetry.lastConfirmedRebirthTime = now
                    Telemetry.rebConfirmedSeq += 1
                end
                Telemetry.lastKnownRebirthCount = num
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(num, true)
                end
            end))
        end
    end
    attachRebirthListener()

    pcall(function()
        if TextChatService then
            local prevHook = TextChatService.OnIncomingMessage
            TextChatService.OnIncomingMessage = function(message)
                local props = Instance.new("TextChatMessageProperties")
                if prevHook then
                    local ok, res = pcall(prevHook, message)
                    if ok and res then props = res end
                end
                if Config.Active and Config.HideNameEnabled and message and message.TextSource and message.TextSource.UserId == Player.UserId then
                    local curPrefix = (props.PrefixText ~= "" and props.PrefixText) or message.PrefixText or ""
                    local masked = Visuals.replaceNameOnly(curPrefix, Config.HideNameAlias or "ANONYMOUS")
                    if masked then props.PrefixText = masked end
                end
                return props
            end
        end
    end)

    local function watchGui(rootGui, isPlayerGui)
        if not rootGui then return end
        Core.track(rootGui.DescendantAdded:Connect(function(d)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            local needHide = Config.HideNameEnabled
            local needAntiLag = Config.RepAntiLag and Runtime.RepGateOpen and (Config.FastRep or Config.AIFastRep or Config.AutoRep)
            if not (needHide or needAntiLag) then return end
            if needAntiLag then
                local sgFast = d:FindFirstAncestorOfClass("ScreenGui")
                if sgFast and Perf.isSuppressedPopupHost(sgFast) then return end
                Perf.handleRepAntiLagDesc(d)
            end
            if needHide and d:IsA("TextLabel") then Visuals.bindHideName(d) end
        end))
    end
    watchGui(Player:FindFirstChildOfClass("PlayerGui"), true)
    watchGui(SafeService("SoundService"), false)
    pcall(function()
        local cg = SafeService("CoreGui")
        watchGui(cg and cg:FindFirstChild("PlayerList"), false)
        watchGui(cg and cg:FindFirstChild("ExperienceChat"), false)
    end)

    Core.track(Players.PlayerAdded:Connect(function(plr)
        if myGen ~= Runtime.Gen or not Config.Active then return end
        local okI, res = pcall(ThreatScanner.inspectPlayer, plr)
        if okI and res then
            warn(M.fmtStr("[YuiHub] [THREAT] Staff/Moderator joined: %s (%s)", tostring(res.username), table.concat(res.reasons or {}, ", ")))
        end
    end))
    Core.track(ReplicatedStorage.DescendantAdded:Connect(function(d)
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            Remotes.lastScan = -100
        end
    end))
    Core.track(Player.DescendantAdded:Connect(function(d)
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then Remotes.lastScan = -100
        elseif d:IsA("ValueBase") and (d.Parent == Player or (d.Parent and d.Parent.Parent == Player)) then
            Telemetry.clearCache(); attachRebirthListener()
        end
    end))
    pcall(function()
        local cs = SafeService("CollectionService")
        if cs and cs.GetInstanceAddedSignal then
            Core.track(cs:GetInstanceAddedSignal("BossEventBoss"):Connect(function(inst)
                if myGen == Runtime.Gen and Config.Active then Combat.registerCandidateModel(inst) end
            end))

        end
    end)
    Core.track(workspace.DescendantAdded:Connect(function(d)
        if myGen ~= Runtime.Gen or not Config.Active then return end

        if d:IsA("BasePart") then
            if d.Name == "BossDamageHitbox" then
                Combat.registerCandidateModel(d)
                return
            end
            if not (Config.AutoKillBoss and BossEngine.currentBossModel) then return end
            if d.CanCollide then return end
            local myChar = Player.Character
            if myChar and d:IsDescendantOf(myChar) then return end
            local tgtObj = BossEngine.currentTargetObj
            local bRoot = tgtObj and (tgtObj.part or tgtObj.head) or BossEngine.currentBossModel.PrimaryPart
            if not (bRoot and bRoot.Parent) then return end
            local dp, bp = d.Position, bRoot.Position
            local dx, dz = dp.X - bp.X, dp.Z - bp.Z
            if (dx * dx + dz * dz) > (185 * 185) then return end

            -- Record nearby non-collidable BaseParts spawned AFTER streaming settles (never treat streamed-in Beach Arena decor as attacks!)
            local nowS = M.clock()
            local isDuringStreamSettle = nowS < (BossEngine.streamSettleUntil or 0)
            local dLow = d.Name:lower()
            local hasAtkKw = dLow:find("aoe", 1, true) or dLow:find("telegraph", 1, true) or dLow:find("warning", 1, true)
                or dLow:find("indicator", 1, true) or dLow:find("slam", 1, true) or dLow:find("shockwave", 1, true)
                or dLow:find("laser", 1, true) or dLow:find("beam", 1, true) or dLow:find("cone", 1, true)
                or dLow:find("explosion", 1, true) or dLow:find("meteor", 1, true)
            if isDuringStreamSettle and not hasAtkKw then
                if d.Transparency < 0.96 then
                    BossEngine.staticArenaParts[d] = true
                else
                    BossEngine.seenHiddenParts[d] = true
                end
                return
            end
            BossEngine.spawnedPartTimes[d] = nowS
            local bFloorY = BossEngine.arenaFloorY or (bp.Y - 6)
            local okD, rad, isImm, meta = BossEngine.isDangerPart(d, BossEngine.currentBossModel, bp, bFloorY)
            if okD then
                local sz = d.Size
                local hSz = M.max(sz.X, sz.Y, sz.Z) * 0.5
                BossEngine.trackedDangerInsts[d] = {
                    seen = nowS,
                    immediate = (isImm == true),
                    rad = rad or 60,
                    initSz = hSz,
                    lastSz = hSz,
                    lastPos = d.Position,
                    lastChangeT = nowS,
                    meta = meta,
                }
                BossEngine.activeDangerParts[#BossEngine.activeDangerParts + 1] = d
                BossEngine.lastAoeCheck = -100
            else
                BossEngine.recentSpawnedParts[d] = nowS
            end
            return
        elseif d:IsA("ProximityPrompt") then
            if Config.AutoKillBoss then
                local pt = ((d.ObjectText or "") .. " " .. (d.ActionText or "") .. " " .. d.Name):lower()
                if pt:find("boss", 1, true) or pt:find("chest", 1, true) or pt:find("claim reward", 1, true) then
                    BossEngine.chestLastScanT = -100
                end
            end
            return
        elseif d:IsA("Explosion") then
            if Config.AutoKillBoss and BossEngine.currentBossModel then
                local tgtObj = BossEngine.currentTargetObj
                local rawBlast = tonumber(d.BlastRadius) or 0
                if rawBlast >= 45 then
                    local bRoot = tgtObj and (tgtObj.part or tgtObj.head) or BossEngine.currentBossModel.PrimaryPart
                    if bRoot and bRoot.Parent and (d.Position - bRoot.Position).Magnitude <= 160 then
                        local nowS = M.clock()
                        BossEngine.wasTelegraphActive = true
                        BossEngine.wasImmediateHazard = true
                        BossEngine.aoeFlagUntil = nowS + 0.28
                        BossEngine.evadeUntil = M.max(BossEngine.evadeUntil, nowS + 0.28)
                    end
                end
            end
            return
        elseif d:IsA("Model") then
            local p = d.Parent
            local pl = p and p.Name:lower() or ""
            if p == workspace or pl:find("boss") or pl:find("arena") then
                Combat.registerCandidateModel(d)
            end
        elseif d:IsA("Humanoid") or d:IsA("AnimationController") then
            Combat.registerCandidateModel(d)
        end
    end))
    local function watchCharacter(char)
        if not char then return end
        Core.track(char.DescendantAdded:Connect(function(d)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if Config.HideNameEnabled and d:IsA("TextLabel") then Visuals.bindHideName(d) end
            if Config.RepAntiLag then Perf.handleRepAntiLagDesc(d) end
        end))
    end
    if Player.Character then watchCharacter(Player.Character) end

    Core.track(Player.CharacterAdded:Connect(function(newChar)
        Combat.char = nil; Combat.joints = {}; Combat.origC0 = {}
        Combat.rockTargets = {}; Combat.bossTargets = {}; Combat.playerTargets = {}
        Combat.lastTargetScan = -100; Combat.lastDeepScan = -100
        CharPhysics.freezeCF = nil; CharPhysics.freezeChar = nil; CharPhysics.freezeAnchoredBackup = nil
        BossEngine.lastHoverCF = nil; BossEngine.tweenStartPos = nil; BossEngine.hasLandedOnHead = false; BossEngine.noClipChar = nil
        BossEngine.evadingAOE = false; BossEngine.evadeHoldCF = nil; BossEngine.arenaCenter = nil; BossEngine.dodgeEscapeDir = nil; BossEngine.evadeUntil = 0; BossEngine.aoeFlagUntil = 0
        BossEngine.wasTelegraphActive = false; BossEngine.wasImmediateHazard = false; BossEngine.postAttackHoldUntil = 0; BossEngine.lastSafeDist = 380
        BossEngine.currentTargetObj = nil; BossEngine.prevEngagedModel = nil; BossEngine.prevEngagedHP = nil
        Remotes.lastScan = -100
        if Config.HideNameEnabled then task.defer(Visuals.refreshHideNames) end
        if CharPhysics.freezeEnabled then task.defer(function() CharPhysics.applyFreeze(true) end) end
        watchCharacter(newChar)
    end))

    -- 1. ZERO-LAG BURST REPS + TELEMETRY + LOW-LAG RENDER STEP
    do
        local FAST_REP_PING_STOP_MS = 450
        local FAST_REP_PING_RESUME_MS = 300
        local FAST_REP_QUEUE_LAG_STOP_MS = 150
        local FAST_REP_PREDICT_PING_MS = 410
        local FAST_REP_SEND_SPIKE_KBPS = 95
        local pingStatItem = nil
        pcall(function() pingStatItem = Stats.Network.ServerStatsItem["Data Ping"] end)
        local function readInstantPingMs()
            local dataMs, netMs = nil, nil
            if pingStatItem then
                local okP, rawP = pcall(pingStatItem.GetValue, pingStatItem)
                if okP and type(rawP) == "number" and rawP == rawP and rawP >= 0 then
                    dataMs = rawP
                end
            end
            local okN, netSec = pcall(Player.GetNetworkPing, Player)
            if okN and type(netSec) == "number" and netSec == netSec and netSec > 0 then
                netMs = netSec * 1000
            end
            local liveMs = dataMs or netMs or tonumber(Telemetry.rawPing) or tonumber(Telemetry.livePing) or 0
            if dataMs and netMs and netMs > dataMs then
                liveMs = netMs
            end
            local queueLagMs = (dataMs and netMs) and M.max(0, dataMs - netMs) or 0
            local rounded = M.max(0, M.floor(liveMs + 0.5))
            Telemetry.rawPing = rounded
            return liveMs, rounded, queueLagMs, netMs or liveMs
        end

        local carryRemainder, autoRepAcc, activeToken = 0, 0, Runtime.SessionTokens.rep
        local fastRepLastClock, fastRepPingPaused = M.clock(), false
        local fastRepEvalT, fastRepPrevPing, fastRepPingVel = 0, 0, 0
        local fastRepPauseReason = "PING"
        local aiLastClock, aiEvalT, aiPrevPing, aiBestSafeRate, aiStableSec = M.clock(), 0, 0, 120, 0
        local calibCheckT, calibPrevSum = M.clock(), 0
        local REP_PRESET_RATES = {
            Default = 468,
            Ultra = 1000,
            ["Ultra Plus"] = 2000,
            Overlord = 4000,
            ["Overlord Max"] = 8000,
        }

        local function runRepCalibration(remote, nowT)
            if (nowT - calibCheckT) < 0.25 then return remote end
            local directMuscle = Player:FindFirstChild("muscleEvent")
            local isCoreMuscle = (directMuscle ~= nil) and (remote == directMuscle or (remote.Name == "muscleEvent" and remote.Parent == Player))
            local curSum = Telemetry.getStatNum("Strength") + Telemetry.getStatNum("Durability") + Telemetry.getStatNum("Agility")
            if curSum > calibPrevSum then
                Remotes.calibratedRemote = remote
                Remotes.gainScores[remote] = (Remotes.gainScores[remote] or 0) + 1
                Remotes.zeroGainCounts[remote] = 0
                if isCoreMuscle then Remotes.variantByRemote[remote] = 1 end
            elseif curSum < calibPrevSum then
                calibPrevSum = curSum
                calibCheckT = nowT
                return remote
            elseif curSum >= 9e15 and (Remotes.gainScores[remote] or 0) > 0 then
                Remotes.calibratedRemote = remote
                Remotes.zeroGainCounts[remote] = 0
            elseif isCoreMuscle then
                Remotes.variantByRemote[remote] = 1
            else
                local zc = (Remotes.zeroGainCounts[remote] or 0) + 1
                Remotes.zeroGainCounts[remote] = zc
                if Remotes.calibratedRemote == remote and zc >= 3 then
                    Remotes.calibratedRemote = nil
                end
                local wrapped = Remotes.rotateRepVariant(remote)
                if wrapped and #Remotes.muscleList > 1 then
                    Remotes.activeMuscleIdx = (Remotes.activeMuscleIdx % #Remotes.muscleList) + 1
                    remote = Remotes.getPrimaryMuscle() or remote
                end
            end
            calibPrevSum = curSum
            calibCheckT = nowT
            return remote
        end

        local function fireRepBatch(remote, isFunc, fireFn, argCount, arg1, arg2, count, sliceSec, maxRf, stopAtPingMs, stopAtSendKbps)
            local done, trippedPing = 0, false
            local t0 = M.clock()
            local function shouldAbort()
                if not Runtime.RepGateOpen or activeToken ~= Runtime.SessionTokens.rep or (M.clock() - t0) > sliceSec then
                    return true
                end
                if stopAtPingMs then
                    local liveMs, _, qLagMs = readInstantPingMs()
                    if liveMs >= stopAtPingMs or (liveMs >= FAST_REP_PING_RESUME_MS and qLagMs >= FAST_REP_QUEUE_LAG_STOP_MS) then
                        trippedPing = true
                        return true
                    end
                    if stopAtSendKbps and liveMs >= FAST_REP_PING_RESUME_MS then
                        local okS, sKbps = pcall(function() return Stats.DataSendKbps end)
                        if okS and type(sKbps) == "number" and sKbps >= stopAtSendKbps then
                            trippedPing = true
                            return true
                        end
                    end
                end
                return false
            end
            if isFunc then
                local cap = M.min(count, maxRf or 64)
                for i = 1, cap do
                    if not (Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep) then break end
                    if stopAtPingMs and (i % 24 == 0) and readInstantPingMs() >= stopAtPingMs then
                        trippedPing = true
                        break
                    end
                    if argCount == 0 then task.spawn(pcall, fireFn, remote)
                    elseif argCount == 1 then task.spawn(pcall, fireFn, remote, arg1)
                    else task.spawn(pcall, fireFn, remote, arg1, arg2) end
                    done += 1
                end
            elseif argCount == 0 then
                for i = 1, count do
                    local okF = pcall(fireFn, remote)
                    if not okF then break end
                    done += 1
                    if (i % 48 == 0) and shouldAbort() then break end
                end
            elseif argCount == 1 then
                for i = 1, count do
                    local okF = pcall(fireFn, remote, arg1)
                    if not okF then break end
                    done += 1
                    if (i % 48 == 0) and shouldAbort() then break end
                end
            else
                for i = 1, count do
                    local okF = pcall(fireFn, remote, arg1, arg2)
                    if not okF then break end
                    done += 1
                    if (i % 48 == 0) and shouldAbort() then break end
                end
            end
            return done, trippedPing
        end

        local function stepRepEngine(dt)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if activeToken ~= Runtime.SessionTokens.rep then
                activeToken = Runtime.SessionTokens.rep
                Core.forceKillAllRepWorkers()
                Runtime.RepGateOpen = (Config.FastRep or Config.AIFastRep or Config.AutoRep)
                Perf.syncRepPopupShield()
                carryRemainder = 0; autoRepAcc = 0
                local nowInit = M.clock()
                local rawTargetInit = tonumber(Config.RepSpeed) or 468
                local initPreset = (Config.RepBurstMode ~= "Custom") and REP_PRESET_RATES[Config.RepBurstMode] or nil
                local initGoal = (Config.RepLimiterOpen or rawTargetInit == M.huge) and M.huge or M.max(1, M.floor(initPreset or rawTargetInit))
                -- Pre-seed clock slightly back so tick 1 fires immediately at exact typed speed (zero gradual ramp!)
                fastRepLastClock = nowInit - 0.0055
                fastRepPingPaused = false
                fastRepEvalT = nowInit
                fastRepPrevPing = M.max(tonumber(Telemetry.rawPing) or 0, tonumber(Telemetry.livePing) or 0)
                fastRepPingVel = 0
                fastRepPauseReason = "PING"
                Telemetry.fastRepEffRate = initGoal
                Telemetry.fastRepState = "EXACT"
                calibCheckT = nowInit
                calibPrevSum = Telemetry.getStatNum("Strength") + Telemetry.getStatNum("Durability") + Telemetry.getStatNum("Agility")
                if Config.AIFastRep then
                    aiLastClock = nowInit - 0.0055
                    aiEvalT = nowInit
                    local pInit = readInstantPingMs()
                    aiPrevPing = pInit
                    aiBestSafeRate = 120
                    aiStableSec = 0
                    Telemetry.aiCurrentRepRate = 220
                    Telemetry.aiState = "ADAPTING"
                    Telemetry.aiOptimalCap = 0
                    if pInit > 0 and pInit < 240 then Telemetry.baselinePing = pInit end
                end
            end
            if not (Config.FastRep or Config.AIFastRep or Config.AutoRep) then
                Runtime.RepGateOpen = false; carryRemainder = 0; autoRepAcc = 0; fastRepPingPaused = false; Perf.syncRepPopupShield(); return
            end
            Runtime.RepGateOpen = true

            local remote = Remotes.getPrimaryMuscle()
            if not (remote and remote.Parent) then return end

            local nowT = M.clock()
            remote = runRepCalibration(remote, nowT)
            if not (remote and remote.Parent) then return end

            local safeDt = (dt == dt and dt > 0) and M.min(dt, 0.05) or 0.01667
            if carryRemainder ~= carryRemainder or carryRemainder < 0 then carryRemainder = 0 end

            local isFunc = remote:IsA("RemoteFunction")
            local fireFn = isFunc and remote.InvokeServer or remote.FireServer
            local variant = Remotes.argVariants[Remotes.variantByRemote[remote] or 1]
            local argCount = variant and #variant or 0
            local arg1, arg2 = variant and variant[1] or nil, variant and variant[2] or nil
            local budgetSec = Perf.frameBudgetSec

            if Config.FastRep then
                local rawTarget = tonumber(Config.RepSpeed) or 468
                local isCustom = (Config.RepBurstMode == "Custom")
                local isUnlimited = Config.RepLimiterOpen or (rawTarget == M.huge)
                local presetRate = (not isCustom) and REP_PRESET_RATES[Config.RepBurstMode] or nil
                local targetPerSec = isUnlimited and M.huge or M.max(1, M.floor(presetRate or rawTarget))
                local guardOn = (Config.RepPingGuard ~= false)

                -- High-precision elapsed time across 3 RunService phases (RenderStepped + Stepped + Heartbeat)
                local phaseDt = nowT - fastRepLastClock
                if phaseDt ~= phaseDt or phaseDt < 0 then phaseDt = 0 end
                phaseDt = M.min(phaseDt, 0.05)
                fastRepLastClock = nowT

                if guardOn then
                    local curPingMs, curPingRounded, queueLagMs = readInstantPingMs()
                    Telemetry.livePing = curPingRounded
                    local baseP = M.clamp(tonumber(Telemetry.baselinePing) or curPingMs, 20, 240)
                    local pingDelta = M.max(0, curPingMs - baseP)

                    local evalDt = nowT - fastRepEvalT
                    if evalDt >= 0.06 then
                        fastRepEvalT = nowT
                        local rawVel = (curPingMs - (fastRepPrevPing or curPingMs)) / evalDt
                        fastRepPingVel = (fastRepPingVel * 0.35) + (rawVel * 0.65)
                        fastRepPrevPing = curPingMs
                    end
                    local projPing = curPingMs + M.max(0, fastRepPingVel) * 0.45

                    if fastRepPingPaused then
                        -- Turns back on IMMEDIATELY the instant live ping drops strictly under 300ms!
                        if curPingMs < FAST_REP_PING_RESUME_MS then
                            fastRepPingPaused = false
                            carryRemainder = 0
                            phaseDt = M.max(phaseDt, 0.0055)
                        else
                            carryRemainder = 0
                            Telemetry.fastRepEffRate = 0
                            Telemetry.fastRepState = (fastRepPauseReason == "PING") and "PING-PAUSE" or "PREDICT-PAUSE"
                            return
                        end
                    else
                        local hardStop    = (curPingMs >= FAST_REP_PING_STOP_MS)
                        local queueStop   = (curPingMs >= FAST_REP_PING_RESUME_MS and queueLagMs >= FAST_REP_QUEUE_LAG_STOP_MS)
                        local predictStop = (curPingMs >= FAST_REP_PING_RESUME_MS and (projPing >= FAST_REP_PREDICT_PING_MS or pingDelta >= 195) and fastRepPingVel >= 110)
                        local bwStop      = false
                        if curPingMs >= FAST_REP_PING_RESUME_MS then
                            local okS, liveSend = pcall(function() return Stats.DataSendKbps end)
                            if okS and type(liveSend) == "number" and liveSend >= FAST_REP_SEND_SPIKE_KBPS then
                                bwStop = true
                            end
                        end

                        if hardStop or queueStop or predictStop or bwStop then
                            fastRepPauseReason = hardStop and "PING" or (queueStop and "QUEUE" or (bwStop and "BW" or "PREDICT"))
                            fastRepPingPaused = true
                            carryRemainder = 0
                            Telemetry.fastRepEffRate = 0
                            Telemetry.fastRepState = hardStop and "PING-PAUSE" or "PREDICT-PAUSE"
                            return
                        end
                    end
                else
                    -- Ping Protection OFF -> zero pauses, raw full speed!
                    fastRepPingPaused = false
                end

                Telemetry.fastRepEffRate = targetPerSec
                Telemetry.fastRepState = guardOn and "EXACT" or "RAW"

                -- High-Throughput 3-Phase Token Bucket (much faster on both Overlord & Custom; uncapped burst when Ping Guard OFF)
                local capCeil = guardOn and 360 or 2500
                local maxSubCap
                if isUnlimited or targetPerSec >= 1e9 then
                    maxSubCap = capCeil
                else
                    maxSubCap = M.clamp(M.ceil(targetPerSec * 0.045) + 12, 48, capCeil)
                end
                local quota = (isUnlimited or targetPerSec >= 1e9) and maxSubCap or ((targetPerSec * phaseDt) + carryRemainder)
                local needed = M.min(M.floor(quota), maxSubCap)
                local done, trippedPing = 0, false

                if needed > 0 and Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep then
                    local baseSlice
                    if not guardOn then
                        baseSlice = (isUnlimited or targetPerSec >= 4000) and 0.0095 or 0.0065
                    else
                        baseSlice = (isUnlimited or targetPerSec >= 4000) and 0.0075
                            or ((targetPerSec >= 1500) and 0.0055 or M.clamp(budgetSec * 2.2, 0.0028, 0.0045))
                    end
                    local rfCap = M.clamp(needed, 1, guardOn and 80 or 160)
                    done, trippedPing = fireRepBatch(
                        remote, isFunc, fireFn, argCount, arg1, arg2, needed, baseSlice, rfCap,
                        guardOn and FAST_REP_PING_STOP_MS or nil,
                        guardOn and FAST_REP_SEND_SPIKE_KBPS or nil
                    )
                    if done > 0 then Telemetry.recordEvent(Telemetry.repTracker, done) end
                end

                if guardOn and trippedPing then
                    fastRepPauseReason = "PING"
                    fastRepPingPaused = true
                    carryRemainder = 0
                    Telemetry.fastRepEffRate = 0
                    Telemetry.fastRepState = "PING-PAUSE"
                    return
                end

                if isUnlimited or targetPerSec >= 1e9 then
                    carryRemainder = 0
                else
                    local rem = quota - done
                    if rem ~= rem or rem < 0 then rem = 0 end
                    carryRemainder = M.clamp(rem, 0, maxSubCap)
                end

            elseif Config.AIFastRep then
                -- Continuous Smooth Closed-Loop AI Rep Optimizer (NO on/off pausing! Auto-locks onto fastest zero-spike speed!)
                local phaseDt = nowT - aiLastClock
                if phaseDt ~= phaseDt or phaseDt < 0 then phaseDt = 0 end
                phaseDt = M.min(phaseDt, 0.05)
                aiLastClock = nowT

                local evalDt = nowT - aiEvalT
                if evalDt >= 0.22 then
                    aiEvalT = nowT
                    local curPing, curPingRounded, queueLagMs = readInstantPingMs()
                    Telemetry.livePing = curPingRounded
                    local baseP = M.clamp(tonumber(Telemetry.baselinePing) or curPing, 20, 220)
                    if baseP <= 20 and curPing > 0 then baseP = curPing; Telemetry.baselinePing = curPing end
                    local pingDelta = M.max(0, curPing - baseP)
                    local slope = curPing - (aiPrevPing or curPing)
                    aiPrevPing = curPing
                    local vel = slope / evalDt
                    local frameMs = M.max(tonumber(Telemetry.liveFrameMs) or 16.6, tonumber(Telemetry.smoothFrameMs) or 16.6)
                    local okS, liveSend = pcall(function() return Stats.DataSendKbps end)
                    local sendKbps = (okS and type(liveSend) == "number") and liveSend or (tonumber(Perf.netSendKbps) or 0)

                    local minAiRate = 50
                    local maxAiRate = 3000
                    local curRate = M.clamp(M.floor(tonumber(Telemetry.aiCurrentRepRate) or 220), minAiRate, maxAiRate)

                    local fallingFast = (vel <= -25)
                    local hardStress  = (not fallingFast) and ((pingDelta >= 38) or (queueLagMs >= 48) or (vel >= 75) or (curPing >= baseP + 50) or (frameMs > 34))
                    local mildStress  = (not fallingFast) and ((pingDelta >= 18) or (queueLagMs >= 24) or (vel >= 32) or (sendKbps >= 55) or (frameMs > 26))
                    local clean       = (pingDelta <= 12) and (queueLagMs <= 16) and (vel <= 12) and (frameMs <= 24)

                    if hardStress then
                        aiStableSec = 0
                        local safeAnchor = M.max(minAiRate, M.min(aiBestSafeRate, M.floor(curRate * 0.85)))
                        Telemetry.aiOptimalCap = (Telemetry.aiOptimalCap > 0) and M.min(Telemetry.aiOptimalCap, safeAnchor) or safeAnchor
                        Telemetry.aiCurrentRepRate = M.max(minAiRate, M.floor(curRate * 0.82))
                        Telemetry.aiState = "TUNING DOWN"
                    elseif mildStress then
                        aiStableSec = 0
                        local safeAnchor = M.max(minAiRate, M.floor(curRate * 0.92))
                        Telemetry.aiOptimalCap = (Telemetry.aiOptimalCap > 0) and M.min(Telemetry.aiOptimalCap, safeAnchor) or safeAnchor
                        Telemetry.aiCurrentRepRate = safeAnchor
                        Telemetry.aiState = "BALANCING"
                    elseif fallingFast then
                        aiStableSec = 0
                        Telemetry.aiState = "SETTLING"
                    elseif clean then
                        aiStableSec += evalDt
                        if aiStableSec >= 0.44 and curRate > aiBestSafeRate then
                            aiBestSafeRate = curRate
                        end
                        if Telemetry.aiOptimalCap > 0 then
                            local sweetSpot = M.max(minAiRate, M.floor(Telemetry.aiOptimalCap * 0.96))
                            if curRate < sweetSpot then
                                Telemetry.aiCurrentRepRate = M.min(sweetSpot, curRate + M.max(12, M.floor((sweetSpot - curRate) * 0.40)))
                                Telemetry.aiState = "SCALING UP"
                            elseif aiStableSec >= 3.5 and Telemetry.aiOptimalCap < maxAiRate then
                                aiStableSec = 1.8
                                Telemetry.aiOptimalCap = M.min(maxAiRate, M.floor(Telemetry.aiOptimalCap * 1.08) + 15)
                                Telemetry.aiState = "PROBING"
                            else
                                Telemetry.aiState = "OPTIMAL"
                            end
                        else
                            local stepUp = M.max(20, M.floor(curRate * 0.14))
                            Telemetry.aiCurrentRepRate = M.min(maxAiRate, curRate + stepUp)
                            Telemetry.aiState = (Telemetry.aiCurrentRepRate >= maxAiRate) and "OPTIMAL" or "SCALING UP"
                        end
                    else
                        Telemetry.aiState = (Telemetry.aiOptimalCap > 0) and "OPTIMAL" or "STEADY"
                    end
                end

                local aiRate = M.clamp(M.floor(tonumber(Telemetry.aiCurrentRepRate) or 220), 50, 3000)
                local exactQuota = (aiRate * phaseDt) + carryRemainder
                local toFire = M.min(M.floor(exactQuota), 48)
                local done = 0
                if toFire > 0 and Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep then
                    local aiBudget = M.clamp(budgetSec * 1.5, 0.0014, 0.0032)
                    done = fireRepBatch(remote, isFunc, fireFn, argCount, arg1, arg2, toFire, aiBudget, 24, nil, nil)
                    if done > 0 then Telemetry.recordEvent(Telemetry.repTracker, done) end
                end
                local rem = exactQuota - done
                if rem ~= rem or rem < 0 then rem = 0 end
                carryRemainder = M.clamp(rem, 0, 6)

            elseif Config.AutoRep then
                -- Exact 50 reps/sec steady auto-rep
                autoRepAcc = M.min(autoRepAcc + (50 * safeDt), 8)
                local steps = M.floor(autoRepAcc)
                if steps > 0 and Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep then
                    autoRepAcc -= steps
                    local done = fireRepBatch(remote, isFunc, fireFn, argCount, arg1, arg2, steps, 0.0020, 8, nil, nil)
                    if done > 0 then Telemetry.recordEvent(Telemetry.repTracker, done) end
                end
            end
        end

        local HudUpdaters = {}
        function HudUpdaters.Strength(UI, now, hudDt)
            local repActive = Runtime.RepGateOpen and (Config.AutoRep or Config.AIFastRep or Config.FastRep)
            local smoothRepRate = Telemetry.sampleRate(Telemetry.repTracker, hudDt, repActive)
            local curStr, curDura = Telemetry.getStatNum("Strength"), Telemetry.getStatNum("Durability")
            if Telemetry.baseStr == nil and curStr > 0 then Telemetry.baseStr = curStr; Telemetry.strPredictor = Telemetry.newGainPred(curStr) end
            if Telemetry.baseDura == nil and curDura > 0 then Telemetry.baseDura = curDura; Telemetry.duraPredictor = Telemetry.newGainPred(curDura) end
            local strElapsed = M.max(0.01, now - Telemetry.strStartTime)
            local strGained  = Telemetry.baseStr and M.max(0, curStr - Telemetry.baseStr) or 0
            local duraGained = Telemetry.baseDura and M.max(0, curDura - Telemetry.baseDura) or 0
            local strRate  = Telemetry.updateGainPred(Telemetry.strPredictor, curStr, now, repActive, strGained, strElapsed)
            local duraRate = Telemetry.updateGainPred(Telemetry.duraPredictor, curDura, now, repActive, duraGained, strElapsed)

            if UI.strStatus then
                if not repActive then
                    UI.strStatus.Text = "Status: Inactive | reps/sec: 0"
                    UI.strStatus.TextColor3 = Theme.Red
                elseif Config.FastRep and Config.RepPingGuard ~= false and (Telemetry.fastRepState == "PING-PAUSE" or Telemetry.fastRepState == "PREDICT-PAUSE") then
                    local pauseTag = (Telemetry.fastRepState == "PREDICT-PAUSE") and "Pre-Spike Drain (<300ms)" or "Ping Pause (Resumes <300ms)"
                    UI.strStatus.Text = M.fmtStr("Status: %s | Ping: %d ms", pauseTag, Telemetry.rawPing > 0 and Telemetry.rawPing or Telemetry.livePing)
                    UI.strStatus.TextColor3 = Theme.Yellow
                else
                    local isOpen = Config.FastRep and (Config.RepLimiterOpen or tonumber(Config.RepSpeed) == M.huge)
                    local rDisp = isOpen and ("Inf (" .. Core.fmtCompact(smoothRepRate) .. ")") or Core.fmtExactInt(M.floor(smoothRepRate + 0.5))
                    UI.strStatus.Text = M.fmtStr("Status: Farming | reps/sec: %s | Ping: %d ms", rDisp, Telemetry.livePing)
                    UI.strStatus.TextColor3 = Theme.Green
                end
            end
            if UI.strRuntime then UI.strRuntime.Text = "Runtime: " .. Core.fmtTime(repActive and strElapsed or 0) end
            if UI.strValLine then UI.strValLine.Text = M.fmtStr("Strength: %s | Gained: %s", Core.fmt(curStr), Core.fmt(strGained)) end
            if UI.durValLine then UI.durValLine.Text = M.fmtStr("Durability: %s | Gained: %s", Core.fmt(curDura), Core.fmt(duraGained)) end
            if UI.strAvgLine then
                UI.strAvgLine.Text = (repActive and strRate > 0)
                    and M.fmtStr("Str Ø: +%s/s | +%s/m | +%s/h | +%s/d | +%s/w | +%s/mo | +%s/y",
                        Core.fmtCompact(strRate), Core.fmtCompact(strRate * 60), Core.fmtCompact(strRate * 3600),
                        Core.fmtCompact(strRate * 86400), Core.fmtCompact(strRate * 604800), Core.fmtCompact(strRate * 2592000), Core.fmtCompact(strRate * 31536000))
                    or "Str Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y"
            end
            if UI.durAvgLine then
                UI.durAvgLine.Text = (repActive and duraRate > 0)
                    and M.fmtStr("Dura Ø: +%s/s | +%s/m | +%s/h | +%s/d | +%s/w | +%s/mo | +%s/y",
                        Core.fmtCompact(duraRate), Core.fmtCompact(duraRate * 60), Core.fmtCompact(duraRate * 3600),
                        Core.fmtCompact(duraRate * 86400), Core.fmtCompact(duraRate * 604800), Core.fmtCompact(duraRate * 2592000), Core.fmtCompact(duraRate * 31536000))
                    or "Dura Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y"
            end
            if UI.recSpeedLabel then
                local modeDisp
                if Config.AutoRep then
                    modeDisp = "Auto Reps (50/s)"
                elseif Config.AIFastRep then
                    local capTag = (Telemetry.aiOptimalCap and Telemetry.aiOptimalCap > 0) and (" | Opt " .. tostring(Telemetry.aiOptimalCap)) or ""
                    modeDisp = M.fmtStr("AI [%s] (%d/s%s)", tostring(Telemetry.aiState or "OPTIMAL"), M.floor(tonumber(Telemetry.aiCurrentRepRate) or 220), capTag)
                elseif Config.RepBurstMode == "Custom" then
                    local rawSpd = tonumber(Config.RepSpeed) or 468
                    local spdDisp = (Config.RepLimiterOpen or rawSpd == M.huge) and "Inf"
                        or ((rawSpd >= 1e6) and Core.fmtCompact(rawSpd) or Core.fmtExactInt(M.floor(rawSpd)))
                    modeDisp = "Custom (" .. spdDisp .. "/s)"
                else
                    modeDisp = tostring(Config.RepBurstMode or "Default") .. " (" .. Core.fmtExactInt(M.floor(tonumber(Config.RepSpeed) or 468)) .. "/s)"
                end
                local guardTag
                if Config.AIFastRep then
                    guardTag = "Continuous AI (No On/Off)"
                elseif Config.RepPingGuard == false then
                    guardTag = "OFF (RAW)"
                elseif Config.FastRep and Telemetry.fastRepState == "PREDICT-PAUSE" then
                    guardTag = "SHIELD DRAIN (" .. tostring(fastRepPauseReason or "QUEUE") .. ")"
                elseif Config.FastRep and Telemetry.fastRepState == "PING-PAUSE" then
                    guardTag = "PAUSED (<300ms Instant Resume)"
                else
                    guardTag = "ON (<300ms Instant Resume)"
                end
                local newRec = M.fmtStr("Mode: %s | Anti-Lag: %s | Ping Guard: %s",
                    modeDisp, Config.RepAntiLag and "ON" or "OFF", guardTag)
                if UI.recSpeedLabel.Text ~= newRec then UI.recSpeedLabel.Text = newRec end
            end
        end

        function HudUpdaters.Rebirth(UI, now)
            local curStr, curReb = Telemetry.getStatNum("Strength"), Telemetry.getStatNum("Rebirths")
            if Telemetry.baseReb == nil and curReb > 0 then Telemetry.baseReb = curReb end
            local rebEl = M.max(0.01, now - Telemetry.rebStartTime)
            local rebGain = Telemetry.baseReb and M.max(0, curReb - Telemetry.baseReb) or 0
            local reqStr = Telemetry.getNextRebirthReq(curReb)
            local pctReady = M.clamp((curStr / M.max(1, reqStr)) * 100, 0, 100)
            local strRate = Telemetry.strPredictor.emaRatePerSec
            local missingStr = M.max(0, reqStr - curStr)
            local strEta = (missingStr <= 0) and 0 or ((strRate > 0) and (missingStr / strRate) or M.huge)

            if UI.rebStatus then
                if Config.RebirthTargetEnabled and Telemetry.rebTargetReached then
                    local tgtStr = (Config.RebirthTargetValue == M.huge) and "Inf" or Core.fmt(Config.RebirthTargetValue)
                    UI.rebStatus.Text = M.fmtStr("Status: Target Reached (%s / %s)", Core.fmt(curReb), tgtStr)
                    UI.rebStatus.TextColor3 = Theme.CyberCyan
                elseif not Config.AutoRebirth then UI.rebStatus.Text = "Status: Inactive"; UI.rebStatus.TextColor3 = Theme.Red
                elseif Telemetry.rebCooldownLeft > 0 then
                    UI.rebStatus.Text = M.fmtStr("Status: %s | %.2fs / 7.00s", Telemetry.rebHasServerCd and "Server CD +1s" or "Free Delay CD", Telemetry.rebCooldownLeft)
                    UI.rebStatus.TextColor3 = Theme.Green
                elseif Config.SmartRebirthGuard and curStr < reqStr then
                    UI.rebStatus.Text = M.fmtStr("Status: Charging Strength (%.1f%%)", pctReady); UI.rebStatus.TextColor3 = Theme.Yellow
                else UI.rebStatus.Text = "Status: Rebirthing (7.00s Cycle Ready)"; UI.rebStatus.TextColor3 = Theme.Green end
            end
            if UI.rebRuntime then UI.rebRuntime.Text = "Runtime: " .. Core.fmtTime(Config.AutoRebirth and rebEl or 0) end
            if UI.rebValLine then
                local mt = (Telemetry.lastRebGainPerCycle > 0) and M.fmtStr(" (+%s/reb)", Core.fmtCompact(Telemetry.lastRebGainPerCycle)) or ""
                UI.rebValLine.Text = M.fmtStr("Rebirths: %s | Gained: %s%s", Core.fmt(curReb), Core.fmt(rebGain), mt)
            end
            if UI.rebTargetLine then
                if not Config.RebirthTargetEnabled then
                    UI.rebTargetLine.Text = "Rebirth Target: OFF"
                    UI.rebTargetLine.TextColor3 = Theme.Muted
                elseif Config.RebirthTargetValue == M.huge then
                    UI.rebTargetLine.Text = M.fmtStr("Rebirth Target: %s / Inf (Non-Stop)", Core.fmt(curReb))
                    UI.rebTargetLine.TextColor3 = Theme.SakuraSoft
                elseif curReb >= (tonumber(Config.RebirthTargetValue) or 0) then
                    local gpTag = Telemetry.gamepassAutoRebDisabled and " | Gamepass OFF" or ""
                    UI.rebTargetLine.Text = M.fmtStr("Rebirth Target: REACHED (%s / %s)%s", Core.fmt(curReb), Core.fmt(Config.RebirthTargetValue), gpTag)
                    UI.rebTargetLine.TextColor3 = Theme.Green
                else
                    local left = M.max(0, (tonumber(Config.RebirthTargetValue) or 0) - curReb)
                    UI.rebTargetLine.Text = M.fmtStr("Rebirth Target: %s / %s (%s left)", Core.fmt(curReb), Core.fmt(Config.RebirthTargetValue), Core.fmt(left))
                    UI.rebTargetLine.TextColor3 = Theme.SakuraSoft
                end
            end
            if UI.rebProgLine then
                UI.rebProgLine.Text = M.fmtStr("Next Rebirth: %.1f%% (%s / %s Str) | ETA: %s",
                    pctReady, Core.fmtCompact(curStr), Core.fmtCompact(reqStr), (strEta == M.huge) and "Farm Str" or Core.fmtShortEta(strEta))
            end
            if UI.rebAvgLine then
                if Config.AutoRebirth and (rebGain > 0 or Telemetry.lastRebGainPerCycle > 0) then
                    local g6 = (Telemetry.lastRebGainPerCycle > 0) and Telemetry.lastRebGainPerCycle or ((rebGain / M.max(1, rebEl)) * LEGIT_GAMEPASS_REBIRTH_COOLDOWN)
                    local rps = (rebGain > 0 and rebEl >= LEGIT_GAMEPASS_REBIRTH_COOLDOWN) and (rebGain / rebEl) or (g6 / M.max(1, Telemetry.rebCycleDuration))
                    UI.rebAvgLine.Text = M.fmtStr("Average: +%s/7s | +%s/h | +%s/d | +%s/w | +%s/mo | +%s/y",
                        Core.fmtCompact(g6), Core.fmtCompact(rps * 3600), Core.fmtCompact(rps * 86400),
                        Core.fmtCompact(rps * 604800), Core.fmtCompact(rps * 2592000), Core.fmtCompact(rps * 31536000))
                else UI.rebAvgLine.Text = "Average: --/7s | --/h | --/d | --/w | --/mo | --/y" end
            end
        end

        function HudUpdaters.Punch(UI, now, hudDt)
            local punActive = Config.AutoPunch
            local smoothPunchRate = Telemetry.sampleRate(Telemetry.punchTracker, hudDt, punActive)
            local punEl = M.max(0.01, now - Telemetry.punStartTime)
            local rInt = M.floor(smoothPunchRate + 0.5)
            if UI.punStatus then
                if punActive then
                    UI.punStatus.Text = M.fmtStr(CharPhysics.freezeEnabled and "Status: Punching (Frozen) | %s/s | Ping: %d ms" or "Status: Punching | %s/s | Ping: %d ms", Core.fmtExactInt(rInt), Telemetry.livePing)
                    UI.punStatus.TextColor3 = Theme.Green
                elseif CharPhysics.freezeEnabled then
                    UI.punStatus.Text = "Status: Frozen (Movement Locked)"; UI.punStatus.TextColor3 = Theme.CyberCyan
                else
                    UI.punStatus.Text = "Status: Inactive"; UI.punStatus.TextColor3 = Theme.Red
                end
            end
            if UI.punRuntime then UI.punRuntime.Text = "Runtime: " .. Core.fmtTime(punActive and punEl or 0) end
            if UI.punValLine then UI.punValLine.Text = M.fmtStr("Punches: %s | Rate: %s/s", Core.fmt(Telemetry.punchesTotal), Core.fmtExactInt(rInt)) end
        end

        function HudUpdaters.Boss(UI)
            if not Config.AutoKillBoss then BossEngine.pollPassiveStatus() end
            if UI.bossStatusLine then
                if UI.bossStatusLine.Text ~= BossEngine.statusText then
                    UI.bossStatusLine.Text = BossEngine.statusText
                end
                local stCol = (not Config.AutoKillBoss and Theme.Red)
                    or (BossEngine.evadingAOE and Theme.Yellow)
                    or (BossEngine.currentBossModel and Theme.Green)
                    or Theme.CyberCyan
                if UI.bossStatusLine.TextColor3 ~= stCol then UI.bossStatusLine.TextColor3 = stCol end
            end
            if UI.bossSpawnedLine then
                local newSpTxt, newSpCol
                if #Combat.bossTargets > 0 then
                    local parts = {}
                    for i = 1, M.min(#Combat.bossTargets, 3) do
                        local b = Combat.bossTargets[i]
                        local kind = "[" .. (b.tierWord or "Boss") .. "]"
                        if b.hpPending then
                            parts[#parts + 1] = M.fmtStr("%s %s (Syncing HP...)", kind, b.name)
                        else
                            local pct = (b.maxHp > 0) and M.clamp((b.hp / b.maxHp) * 100, 0, 100) or 0
                            parts[#parts + 1] = M.fmtStr("%s %s (%s/%s · %.0f%%)", kind, b.name, Core.fmtCompact(b.hp), Core.fmtCompact(b.maxHp), pct)
                        end
                    end
                    newSpTxt = "Spawned: " .. table.concat(parts, " | ")
                    newSpCol = Theme.Green
                else
                    newSpTxt = "Spawned: None | HP: --"
                    newSpCol = Theme.Muted
                end
                if UI.bossSpawnedLine.Text ~= newSpTxt then UI.bossSpawnedLine.Text = newSpTxt end
                if UI.bossSpawnedLine.TextColor3 ~= newSpCol then UI.bossSpawnedLine.TextColor3 = newSpCol end
            end
            if UI.bossDamageLine then
                local tgtName = BossEngine.currentBossModel and BossEngine.currentBossModel.Name or tostring(Config.SelectedBoss)
                local dTxt = M.fmtStr("Boss Damage: %s (DPS: %s/s) | Targeted: %s",
                    Core.fmtCompact(BossEngine.damageDealt), Core.fmtCompact(BossEngine.liveDps), tgtName)
                if UI.bossDamageLine.Text ~= dTxt then UI.bossDamageLine.Text = dTxt end
            end
            if UI.bossChargeLine then
                local nowC = M.clock()
                local cTxt, cCol
                if BossEngine.evadingAOE then
                    local kind = BossEngine.chargeKind or "Skill"
                    local remS = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" (%.1fs)", BossEngine.chargeRemSec) or ""
                    cTxt = M.fmtStr("DODGING %s: %d%%%s | Skills: %d · Ults: %d", kind:upper(), BossEngine.chargePct, remS, BossEngine.skillChargeCount, BossEngine.ultChargeCount)
                    cCol = Theme.Red
                elseif BossEngine.isCharging then
                    local kind = BossEngine.chargeKind or "Skill"
                    local remS = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" (%.1fs)", BossEngine.chargeRemSec) or ""
                    cTxt = M.fmtStr("CHARGING %s: %d%%%s | Skills: %d · Ults: %d", kind:upper(), BossEngine.chargePct, remS, BossEngine.skillChargeCount, BossEngine.ultChargeCount)
                    cCol = Theme.Yellow
                else
                    local etaPart = "Watching..."
                    if BossEngine.avgSkillInterval > 0 and BossEngine.lastSkillStartT > 0 then
                        local nextS = M.max(0, BossEngine.avgSkillInterval - (nowC - BossEngine.lastSkillStartT))
                        etaPart = M.fmtStr("Next Skill ~%.1fs", nextS)
                    end
                    if BossEngine.avgUltInterval > 0 and BossEngine.lastUltStartT > 0 then
                        local nextU = M.max(0, BossEngine.avgUltInterval - (nowC - BossEngine.lastUltStartT))
                        etaPart = (etaPart == "Watching...") and M.fmtStr("Next Ult ~%.1fs", nextU) or (etaPart .. M.fmtStr(" · Ult ~%.1fs", nextU))
                    end
                    cTxt = M.fmtStr("Charge Tracker: %s | Skills: %d · Ults: %d", etaPart, BossEngine.skillChargeCount, BossEngine.ultChargeCount)
                    cCol = Theme.CyberCyan
                end
                if UI.bossChargeLine.Text ~= cTxt then UI.bossChargeLine.Text = cTxt end
                if UI.bossChargeLine.TextColor3 ~= cCol then UI.bossChargeLine.TextColor3 = cCol end
            end
            if UI.bossKillsLine then
                local kTxt = M.fmtStr("Bosses Killed: %d", BossEngine.kills)
                if UI.bossKillsLine.Text ~= kTxt then UI.bossKillsLine.Text = kTxt end
            end
        end

        function HudUpdaters.Settings(UI)
            if UI.setCopyLabel then
                UI.setCopyLabel.Text = "Copy Target: " .. Remotes.copyProfile
            end
            if UI.setAfkLabel then
                local tTxt = Config.AntiAFK
                    and M.fmtStr("Anti-AFK: ACTIVE (Protected · %d kicks blocked)", Runtime.antiAfkBlocked)
                    or "Anti-AFK: OFF (Idle kick unprotected)"
                if UI.setAfkLabel.Text ~= tTxt then UI.setAfkLabel.Text = tTxt end
                UI.setAfkLabel.TextColor3 = Config.AntiAFK and Theme.Green or Theme.Yellow
            end
        end

        Core.track(RunService.Stepped:Connect(function(_, stepDt)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if (Config.FastRep or Config.AIFastRep) and Runtime.RepGateOpen then
                stepRepEngine(stepDt)
            end
            if Config.AutoKillBoss then BossEngine.maintainHold() end
            if CharPhysics.freezeEnabled and not Config.AutoKillBoss then CharPhysics.stepFreeze() end
            if Config.AutoPunch or Config.AutoKillBoss or Combat.swingProgress < 1 then
                Combat.stepKinematics(stepDt)
            end
        end))

        -- Reuses hoisted pingStatItem from rep engine
        local function samplePingTelemetry()
            if pingStatItem then
                local okP, rawP = pcall(pingStatItem.GetValue, pingStatItem)
                if okP and type(rawP) == "number" then
                    if Perf.lastRawPing > 0 then
                        local diff = M.abs(rawP - Perf.lastRawPing)
                        Perf.pingJitterMs = M.floor(Perf.pingJitterMs * 0.6 + diff * 0.4 + 0.5)
                    end
                    Perf.lastRawPing = rawP
                    Telemetry.rawPing = M.max(0, M.floor(rawP + 0.5))
                    if Telemetry.smoothPing <= 0 then
                        Telemetry.smoothPing = rawP
                    else
                        Telemetry.smoothPing += (rawP - Telemetry.smoothPing) * 0.45
                    end
                    Telemetry.livePing = M.max(0, M.floor(Telemetry.smoothPing + 0.5))
                    if not Runtime.RepGateOpen and not Config.AutoPunch and rawP > 0 and rawP < 250 then
                        if Telemetry.baselinePing <= 0 then
                            Telemetry.baselinePing = rawP
                        else
                            Telemetry.baselinePing += (rawP - Telemetry.baselinePing) * 0.18
                        end
                    end
                end
            end
            local okS, sent = pcall(function() return Stats.DataSendKbps end)
            if okS and type(sent) == "number" then Perf.netSendKbps = sent end
        end

        local lastHudRefresh, lastPingSample = 0, 0
        Core.track(RunService.RenderStepped:Connect(function(renderDt)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            local now = M.clock()

            if (Config.FastRep or Config.AIFastRep) and Runtime.RepGateOpen then
                stepRepEngine(renderDt)
            end

            if renderDt > 0 and renderDt < 0.5 then
                local instFPS, instMs = 1 / renderDt, renderDt * 1000
                local alpha = M.clamp(renderDt * 8, 0.06, 0.35)
                Telemetry.smoothFPS += (instFPS - Telemetry.smoothFPS) * alpha
                Telemetry.smoothFrameMs += (instMs - Telemetry.smoothFrameMs) * alpha
                Telemetry.liveRawFPS = M.max(1, M.floor(Telemetry.smoothFPS + 0.5))
                Telemetry.liveFrameMs = Telemetry.smoothFrameMs
            end

            if now - lastPingSample >= 0.12 then
                lastPingSample = now
                samplePingTelemetry()
            end

            local UI = Runtime.UI
            local hudInterval = Config.AutoKillBoss and 0.36 or 0.32
            if UI.Main and UI.Main.Visible then
                if not Config.Minimized and (now - lastHudRefresh >= hudInterval) then
                    local hudDt = now - lastHudRefresh
                    lastHudRefresh = now
                    local updater = HudUpdaters[Runtime.activeTabName]
                    if updater then pcall(updater, UI, now, hudDt) end
                elseif Config.Minimized and UI.MinPerfLabel and UI.formatMinPerfRichText and (now - lastHudRefresh >= 0.12) then
                    lastHudRefresh = now
                    if not UI.MinPerfLabel.Visible then UI.MinPerfLabel.Visible = true end
                    local okF, txt = pcall(UI.formatMinPerfRichText)
                    if okF and txt and UI.MinPerfLabel.Text ~= txt then UI.MinPerfLabel.Text = txt end
                end
            end
        end))

        -- 2. LEGIT AUTO REBIRTH GAMEPASS ENGINE
        local stepRebirthEngine
        do
            local lastAttempt, wasCool, rebTriedAt, rebTriedSeq = 0, false, nil, 0
            local lastToken = Runtime.SessionTokens.reb
            local rfInFlight = setmetatable({}, {__mode = "k"})
            stepRebirthEngine = function()
                local myToken = Runtime.SessionTokens.reb
                if lastToken ~= myToken then
                    lastToken = myToken
                    wasCool = false; rebTriedAt = nil; rebTriedSeq = 0
                end
                local curRebCheck = Telemetry.getStatNum("Rebirths")
                if Config.RebirthTargetEnabled and Telemetry.enforceRebirthTarget(curRebCheck, false) then
                    wasCool = false; rebTriedAt = nil; Telemetry.rebCooldownLeft = 0
                    return
                end
                if Config.AutoRebirth then
                    local now = M.clock()
                    local curReb = curRebCheck
                    if Telemetry.lastKnownRebirthCount == nil then
                        Telemetry.lastKnownRebirthCount = curReb
                    elseif curReb > Telemetry.lastKnownRebirthCount then
                        local gained = curReb - Telemetry.lastKnownRebirthCount
                        if Telemetry.lastConfirmedRebirthTime > 0 then
                            local measured = now - Telemetry.lastConfirmedRebirthTime
                            Telemetry.rebCycleDuration = (measured >= 6.5 and measured <= 8.0) and measured or LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                        else
                            Telemetry.rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                        end
                        Telemetry.lastRebGainPerCycle = gained
                        Telemetry.lastConfirmedRebirthTime = now
                        Telemetry.lastKnownRebirthCount = curReb
                        Telemetry.rebConfirmedSeq += 1
                        rebTriedAt = nil
                    end
                    if rebTriedAt ~= nil and (Telemetry.rebConfirmedSeq > rebTriedSeq or Telemetry.lastConfirmedRebirthTime >= rebTriedAt) then
                        rebTriedAt = nil
                    end

                    local serverCd = Telemetry.readServerRebirthCd(now)
                    local anchor = M.max(Telemetry.lastConfirmedRebirthTime, Telemetry.lastRebFire)
                    local localRem = (anchor > 0) and M.max(0, LEGIT_GAMEPASS_REBIRTH_COOLDOWN - (now - anchor)) or 0
                    local rem = localRem
                    if serverCd ~= nil then
                        Telemetry.rebHasServerCd = true
                        local srvWithDelay = (serverCd > 0) and (serverCd + AUTO_REBIRTH_EXTRA_DELAY) or 0
                        rem = M.max(srvWithDelay, localRem)
                    else
                        Telemetry.rebHasServerCd = false
                    end
                    Telemetry.rebCooldownLeft = rem
                    local justZero = wasCool and (rem <= 0)
                    if rem > 0 then wasCool = true end

                    if rem <= 0 and (justZero or (now - lastAttempt >= 0.08)) then
                        local curStr, reqStr = Telemetry.getStatNum("Strength"), Telemetry.getNextRebirthReq(curReb)
                        if (not Config.SmartRebirthGuard) or (curStr >= reqStr) then
                            local rebRemotes = Remotes.getAllRebirth()
                            local canTryAny = false
                            for _, r in ipairs(rebRemotes) do
                                if r and r.Parent then
                                    if not r:IsA("RemoteFunction") or not (rfInFlight[r] and (now - rfInFlight[r] < 2.5)) then
                                        canTryAny = true
                                        break
                                    end
                                end
                            end
                            if canTryAny then
                                if rebTriedAt ~= nil and (now - rebTriedAt >= 0.50)
                                    and Telemetry.rebConfirmedSeq == rebTriedSeq and Telemetry.lastConfirmedRebirthTime < rebTriedAt then
                                    -- Only rotate non-standard copy remotes when no rebirth has been confirmed yet;
                                    -- NEVER rotate official rebirthRemote away from "rebirthRequest"!
                                    for _, r in ipairs(rebRemotes) do
                                        if r and r.Parent then
                                            local rn = r.Name:lower()
                                            if rn == "rebirthremote" then
                                                Remotes.rebirthVariantByRemote[r] = 1
                                            elseif Telemetry.rebConfirmedSeq == 0 then
                                                local curIdx = Remotes.rebirthVariantByRemote[r] or 1
                                                Remotes.rebirthVariantByRemote[r] = (curIdx % #Remotes.rebirthVariants) + 1
                                            end
                                        end
                                    end
                                    rebTriedAt = nil
                                end
                                wasCool = false; lastAttempt = now; Telemetry.lastRebFire = now
                                if rebTriedAt == nil then
                                    rebTriedAt = now
                                    rebTriedSeq = Telemetry.rebConfirmedSeq
                                end
                                for _, r in ipairs(rebRemotes) do
                                    if r and r.Parent and myToken == Runtime.SessionTokens.reb then
                                        local v = Remotes.rebirthVariants[Remotes.rebirthVariantByRemote[r] or 1]
                                        local arg = v and v[1] or nil
                                        if r:IsA("RemoteFunction") then
                                            if not (rfInFlight[r] and (now - rfInFlight[r] < 2.5)) then
                                                rfInFlight[r] = now
                                                Telemetry.rebInvokeInFlight = true
                                                Telemetry.rebInvokeStart = now
                                                task.spawn(function()
                                                    if arg ~= nil then pcall(r.InvokeServer, r, arg)
                                                    else pcall(r.InvokeServer, r) end
                                                    rfInFlight[r] = nil
                                                    Telemetry.rebInvokeInFlight = false
                                                end)
                                            end
                                        else
                                            if arg ~= nil then pcall(r.FireServer, r, arg)
                                            else pcall(r.FireServer, r) end
                                        end
                                    end
                                end
                            end
                        else
                            rebTriedAt = nil
                        end
                    end
                elseif wasCool or rebTriedAt ~= nil or Telemetry.rebCooldownLeft ~= 0 then
                    wasCool = false; rebTriedAt = nil; rebTriedSeq = 0; Telemetry.rebCooldownLeft = 0; Telemetry.rebHasServerCd = false
                end
            end
        end

        -- 3. CLEAN LOW-PING PUNCH + FAST BOSS PUNCH ENGINE
        local stepPunchEngine
        do
            local punchAcc, lastToken, rightHandNext = 0, Runtime.SessionTokens.pun, true
            stepPunchEngine = function(dt)
                if lastToken ~= Runtime.SessionTokens.pun then lastToken = Runtime.SessionTokens.pun; punchAcc = 0 end
                local myToken = lastToken

                if Config.AutoKillBoss then
                    BossEngine.stepFastPunch(dt)
                end

                if Config.AutoPunch then
                    if not Config.AutoKillBoss then
                        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                        if root then Combat.refreshTargets(root.Position, false) end
                    end
                    local pingDelta = (Telemetry.livePing or 0) - (Telemetry.baselinePing or 65)
                    local stepInt = (pingDelta > 95) and 0.075 or 0.045
                    punchAcc = M.min(punchAcc + M.min(dt, 0.05), stepInt * 2)
                    while punchAcc >= stepInt do
                        punchAcc -= stepInt
                        rightHandNext = not rightHandNext
                        if Combat.executeStrike(rightHandNext, 1, false, nil) then
                            Telemetry.punchesTotal += 1; Telemetry.recordEvent(Telemetry.punchTracker, 1)
                        end
                    end
                elseif punchAcc ~= 0 then
                    punchAcc = 0
                end
            end
        end

        -- 4. GATED REMOTE-ONLY REWARD & AUTO-SPIN + UNIFIED HEARTBEAT
        do
            local hideSweepAcc, afkKeepAcc = 0, 0
            local function pulseAntiAfk(countAsBlock)
                if not (Config.Active and Config.AntiAFK) then return end
                pcall(function()
                    VirtualUser:CaptureController()
                    VirtualUser:ClickButton2(Vector2.new(0, 0))
                    if VirtualUser.Button2Down and VirtualUser.Button2Up then
                        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera and workspace.CurrentCamera.CFrame or CFrame.new())
                        task.delay(0.08, function()
                            pcall(VirtualUser.Button2Up, VirtualUser, Vector2.new(0, 0), workspace.CurrentCamera and workspace.CurrentCamera.CFrame or CFrame.new())
                        end)
                    end
                end)
                Runtime.antiAfkLastT = M.clock()
                if countAsBlock then
                    Runtime.antiAfkBlocked += 1
                end
            end

            Core.track(RunService.Heartbeat:Connect(function(dt)
                if myGen ~= Runtime.Gen or not Config.Active then return end

                if Config.AutoKillBoss then
                    BossEngine.step(dt)
                end
                if Config.FastRep or Config.AIFastRep or Config.AutoRep or Runtime.RepGateOpen or activeToken ~= Runtime.SessionTokens.rep then
                    stepRepEngine(dt)
                end
                Perf.drainRepPopupQueue()
                if Config.AutoRebirth or Config.RebirthTargetEnabled or Telemetry.rebCooldownLeft > 0 then
                    stepRebirthEngine()
                end
                if Config.AutoKillBoss or Config.AutoPunch then
                    stepPunchEngine(dt)
                end

                if Config.HideNameEnabled then
                    hideSweepAcc += dt
                    if hideSweepAcc >= 12.0 then
                        hideSweepAcc = 0
                        task.spawn(Visuals.refreshHideNames)
                    end
                elseif hideSweepAcc ~= 0 then
                    hideSweepAcc = 0
                end

                if Config.AntiAFK then
                    afkKeepAcc += dt
                    if afkKeepAcc >= 540 then
                        afkKeepAcc = 0
                        pulseAntiAfk(false)
                    end
                elseif afkKeepAcc ~= 0 then
                    afkKeepAcc = 0
                end
            end))

            -- 5. MULTI-LAYER ANTI-AFK GUARD (Toggleable in Settings Tab)
            local ourIdledConn
            ourIdledConn = Core.track(Player.Idled:Connect(function()
                if Config.Active and Config.AntiAFK then
                    pulseAntiAfk(true)
                end
            end))
            -- Disable third-party game idle-kick hooks safely when supported
            if type(getconnections) == "function" then
                pcall(function()
                    local isExec = (type(isexecutorclosure) == "function" and isexecutorclosure)
                        or (type(is_synapse_function) == "function" and is_synapse_function)
                        or nil
                    for _, conn in ipairs(getconnections(Player.Idled)) do
                        if conn and conn ~= ourIdledConn and type(conn.Disable) == "function" then
                            local fromExec = false
                            if isExec and type(conn.Function) == "function" then
                                local okE, resE = pcall(isExec, conn.Function)
                                fromExec = (okE and resE == true)
                            end
                            if not fromExec then
                                pcall(conn.Disable, conn)
                            end
                        end
                    end
                end)
            end
        end
    end
end

----------------------------------------------------------------
-- Full Reset, Refresh & Kill Switch Lifecycle
----------------------------------------------------------------
local function resetAllFeaturesToNormal()
    for k in pairs(Runtime.SessionTokens) do Runtime.SessionTokens[k] += 1 end
    Core.forceKillAllRepWorkers()
    for k, v in pairs(DefaultConfig) do Config[k] = v end

    for _, tr in ipairs(Combat.tracks) do pcall(function() if tr.IsPlaying then tr:Stop(0.05) end end) end
    pcall(Combat.restoreJoints)
    pcall(BossEngine.restoreNoClip)
    pcall(BossEngine.returnToOrigin)
    BossEngine.evadingAOE = false; BossEngine.evadeHoldCF = nil; BossEngine.arenaCenter = nil; BossEngine.wasTelegraphActive = false; BossEngine.postAttackHoldUntil = 0
    BossEngine.lastAttackSeq = nil
    BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"}); BossEngine.lastSafeDist = 380
    BossEngine.currentBossModel = nil; BossEngine.currentTargetObj = nil; BossEngine.noClipChar = nil
    BossEngine.prevEngagedModel = nil; BossEngine.prevEngagedHP = nil; BossEngine.hasLandedOnHead = false
    Perf.frameBudgetSec = 0.0016
    Perf.frameProtectActive = false
    pcall(CharPhysics.applyFreeze, false)
    pcall(Perf.setRepPopupShield, false)
    pcall(Visuals.restoreHiddenNames)
end

local function teardownUIOnly()
    Runtime.Gen += 1
    for _, c in ipairs(Runtime.conns) do pcall(function() c:Disconnect() end) end
    Runtime.conns = {}
    if Runtime.UI.ToggleGui then pcall(function() Runtime.UI.ToggleGui:Destroy() end) end
    if Runtime.UI.GUI then pcall(function() Runtime.UI.GUI:Destroy() end) end
    Runtime.UI = {}; Runtime.Setters = {}; Runtime.Pages = {}; Runtime.TabButtons = {}
end

local hardRefresh, destroyAll
hardRefresh = function()
    resetAllFeaturesToNormal()
    teardownUIOnly()
    Remotes.muscleList = {}; Remotes.toolRemotes = {}; Remotes.combatRemotes = {}; Remotes.rebirthList = {}
    Remotes.autoRebirthSettingRemotes = {}
    Telemetry.rebTargetReached = false; Telemetry.gamepassAutoRebDisabled = false
    Remotes.punchRemotes = {}; Remotes.confirmedRebirthRemote = nil
    Remotes.questRemotes = {}; Remotes.dailyRemotes = {}; Remotes.chestRemotes = {}; Remotes.genericRewardRemotes = {}
    Remotes.timeRewardRemotes = {}; Remotes.wheelRemotes = {}; Remotes.wheelChanceItems = {}
    Remotes.activeMuscleIdx = 1; Remotes.lastScan = 0; Remotes.deepScannedOnce = false
    Combat.candidateBossModels = {}
    Combat.adorneeGuiByModel = setmetatable({}, {__mode = "k"})
    Core.evaluateMuscleScope(true)
    Remotes.refresh(true)
    Config.Active = true; Config.Minimized = false
    buildUI(hardRefresh, destroyAll)
    startLoops()
end

destroyAll = function()
    Config.Active = false
    resetAllFeaturesToNormal()
    teardownUIOnly()
    if Runtime.SoundContainer then pcall(function() Runtime.SoundContainer:Destroy() end) end
    Runtime.MeowSounds = {}
    if Env.YuiHubFree == destroyAll then
        Env.YuiHubFree = nil
    end
end

Env.YuiHubFree = destroyAll

ThreatScanner.runLoadingScanner(function()
    buildUI(hardRefresh, destroyAll)
    startLoops()
end, destroyAll)
